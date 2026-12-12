liquidglasstext = {}

local buffers
local blurshader, glassshader
local drawing = false

local blurcode = [[
	uniform vec2 direction;

	vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
	{
		vec4 sum = vec4(0.0);
		float total = 0.0;
		for (int i = -8; i <= 8; i++) {
			float weight = exp(-float(i*i)/18.0);
			sum += Texel(tex, texture_coords + direction*float(i))*weight;
			total += weight;
		}
		return sum/total;
	}
]]

local glasscode = [[
	uniform Image scenery;
	uniform Image backdrop;
	uniform vec2 size;
	uniform vec3 fallback;
	uniform float px;
	uniform float time;
	uniform float wobble;

	vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
	{
		vec2 flow = vec2(
			sin(screen_coords.y/(px*2.6) + time*2.4) + 0.45*sin(screen_coords.y/(px*1.5) - time*1.5),
			cos(screen_coords.x/(px*3.1) + time*1.9) + 0.4*cos(screen_coords.x/(px*1.8) - time*2.2)
		)*px*wobble;
		vec2 p = texture_coords + flow/size;

		vec2 here = Texel(tex, p).rg;
		float v = here.r;
		float aa = 0.7/px;
		float body = smoothstep(0.42 - aa, 0.42 + aa, v);
		float edge = smoothstep(0.17 - aa, 0.17 + aa, v);
		float shadow = smoothstep(0.1, 0.6, Texel(tex, p - vec2(0.45, 0.8)*px/size).r);

		vec2 across = vec2(px*0.4/size.x, 0.0);
		vec2 down = vec2(0.0, px*0.4/size.y);
		vec2 slope = vec2(Texel(tex, p + across).r - Texel(tex, p - across).r, Texel(tex, p + down).r - Texel(tex, p - down).r);
		vec3 normal = normalize(vec3(-slope*2.2, 0.45));
		float depth = smoothstep(0.42, 0.82, v);

		vec3 behind = Texel(backdrop, screen_coords/size).rgb;
		float low = min(behind.r, min(behind.g, behind.b));
		vec3 tint = behind - low + fallback*0.01;
		float high = max(tint.r, max(tint.g, tint.b));
		low = min(tint.r, min(tint.g, tint.b));
		vec3 hue = (tint - low)/max(high - low, 0.001);
		float brightness = dot(hue, vec3(0.299, 0.587, 0.114));
		vec3 overlay = mix(hue, vec3(1.0), max(0.0, 0.42 - brightness)/(1.0 - brightness));

		vec3 through = Texel(scenery, (screen_coords - normal.xy*px*3.0)/size).rgb;
		vec3 glass = mix(through, overlay, 0.82);
		float tintstrength = 0.65*(1.0 - min(color.r, min(color.g, color.b)));
		glass = mix(glass, color.rgb, tintstrength);
		vec3 light = normalize(vec3(-0.5, -0.7, 0.55));
		glass *= 0.9 + 0.25*max(dot(normal, light), 0.0);
		glass += (1.0 - depth)*0.28*mix(overlay, vec3(1.0), 0.5);
		glass += pow(max(dot(normal, normalize(light + vec3(0.0, 0.0, 1.0))), 0.0), 24.0)*0.75*(1.0 - depth*0.6);
		glass += pow(max(dot(normal, normalize(vec3(0.5, 0.7, 0.5))), 0.0), 10.0)*0.3*overlay*(1.0 - depth);

		float under = 1.0 - (1.0 - 0.45*shadow)*(1.0 - 0.72*edge);
		float alpha = body + under*(1.0 - body);
		float solid = clamp(here.g/max(v, 0.001), 0.0, 1.0);
		return vec4(glass*body/max(alpha, 0.001), alpha*solid*color.a);
	}
]]

local function newcanvas(w, h)
	local canvas = love.graphics.newCanvas(w, h)
	canvas:setFilter("linear", "linear")
	return canvas
end

local function ensurebuffers(w, h)
	if buffers and buffers.width == w and buffers.height == h then
		return
	end

	buffers = {
		width = w,
		height = h,
		mask = newcanvas(w, h),
		across = newcanvas(w, h),
		field = newcanvas(w, h),
		snapshot = newcanvas(w, h),
		backdrops = {}
	}

	local bw, bh = w, h
	while bw > 50 do
		bw, bh = math.floor(bw/2), math.floor(bh/2)
		table.insert(buffers.backdrops, newcanvas(bw, bh))
	end
end

local function normalizedfallback(color)
	local r, g, b = color[1], color[2], color[3]
	local high, low = math.max(r, g, b), math.min(r, g, b)
	local range = math.max(high - low, 1)
	return {(r-low)/range, (g-low)/range, (b-low)/range}
end

local function snapshot(target)
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setBlendMode("replace", "premultiplied")
	love.graphics.setColor(255, 255, 255, 255)
	love.graphics.setCanvas(buffers.snapshot)
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.draw(target)

	local source = buffers.snapshot
	for _, backdrop in ipairs(buffers.backdrops) do
		love.graphics.setCanvas(backdrop)
		love.graphics.clear(0, 0, 0, 0)
		love.graphics.draw(source, 0, 0, 0, backdrop:getWidth()/source:getWidth(), backdrop:getHeight()/source:getHeight())
		source = backdrop
	end
	love.graphics.pop()
	return buffers.snapshot, buffers.backdrops[#buffers.backdrops] or buffers.snapshot
end

function liquidglasstext.isdrawing()
	return drawing
end

function liquidglasstext.wantscanvas()
	return not not LiquidGlassText
end

--settings use canvas-pixel coordinates; scene and backdrop are optional for the intro's own background.
function liquidglasstext.draw(printtext, settings)
	if drawing then
		return printtext()
	end

	local target = settings.scene
	local backdrop = settings.backdrop
	if not target then
		target = love.graphics.getCanvas()
		if not target then
			error("liquid glass text needs an active canvas")
		end
	end
	local w, h = target:getDimensions()
	ensurebuffers(w, h)
	if not settings.scene then
		target, backdrop = snapshot(target)
	end

	local r, g, b, a = love.graphics.getColor()
	local top = math.max(0, math.floor(settings.top or 0))
	local bottom = math.min(h, math.floor(settings.bottom or h))
	local clipx, clipy, clipw, cliph = love.graphics.getScissor()
	if bottom <= top or (settings.alpha or 1) <= 0 then
		return
	end

	blurshader = blurshader or love.graphics.newShader(blurcode)
	glassshader = glassshader or love.graphics.newShader(glasscode)

	drawing = true
	love.graphics.push("all")
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setCanvas(buffers.mask)
	love.graphics.clear(0, 0, 0, 0)
	if settings.preserveTransform and clipx then
		love.graphics.setScissor(clipx, clipy, clipw, cliph)
	end
	if not settings.preserveTransform then
		love.graphics.origin()
	end
	love.graphics.setBlendMode("alpha")
	printtext()

	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setColor(255, 255, 255, 255)
	love.graphics.setBlendMode("replace", "premultiplied")
	love.graphics.setShader(blurshader)
	love.graphics.setCanvas(buffers.across)
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.setScissor(0, top, w, bottom-top)
	local sigma = settings.pixelSize*0.45
	blurshader:send("direction", {sigma/3/w, 0})
	love.graphics.draw(buffers.mask)
	love.graphics.setScissor()
	love.graphics.setCanvas(buffers.field)
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.setScissor(0, top, w, bottom-top)
	blurshader:send("direction", {0, sigma/3/h})
	love.graphics.draw(buffers.across)
	love.graphics.pop()

	local textcolor = settings.color or {r, g, b, a}
	local fallback = normalizedfallback(settings.fallback or textcolor)
	glassshader:send("scenery", target)
	glassshader:send("backdrop", backdrop)
	glassshader:send("size", {w, h})
	glassshader:send("fallback", fallback)
	glassshader:send("px", settings.pixelSize)
	glassshader:send("time", settings.time or love.timer.getTime())
	glassshader:send("wobble", accessibility_reducemotion() and 0 or (settings.wobble or 0.32))

	love.graphics.push("all")
	love.graphics.origin()
	local left, right = 0, w
	if settings.preserveTransform and clipx then
		left, right = math.max(left, clipx), math.min(right, clipx+clipw)
		top, bottom = math.max(top, clipy), math.min(bottom, clipy+cliph)
	end
	if right <= left or bottom <= top then
		love.graphics.pop()
		drawing = false
		return
	end
	love.graphics.setScissor(left, top, right-left, bottom-top)
	love.graphics.setBlendMode("alpha")
	love.graphics.setColor(textcolor[1], textcolor[2], textcolor[3], (textcolor[4] or a)*(settings.alpha or 1))
	love.graphics.setShader(glassshader)
	love.graphics.draw(buffers.field)
	love.graphics.pop()
	drawing = false
end
