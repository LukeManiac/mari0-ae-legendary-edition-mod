--Liquid glass for the GUI (in the spirit of iOS 26).
--
--Every glass panel blurs whatever is already drawn behind it, but only inside its own rounded shape, so the
--blur is cut to exactly the part of the element that you can see. The edges bend the backdrop like a lens,
--with a little colour split, a specular rim lit from the top left and a soft shadow underneath.
--
--How the backdrop is read: LÖVE can't sample the canvas it's drawing to, so the first panel drawn on a canvas each frame
--copies that canvas at a third of its size and blurs it in two passes. Every panel after it reads the same copy by
--screen position, unless something it covers was drawn as glass since the copy was made, then the copy is made again.
--When nothing can be read (drawing straight to the window) the glass falls back to a tinted pane.

guiglass = {}

guiglass.enabled = true      --false: plain tinted panes, no backdrop blur
guiglass.quality = "full"    --"full": the backdrop is blurred again every frame
                             --"flat": no backdrop blur at all, tinted panes
guiglass.blur = 0            --frosting: blur radius (sigma) behind a glass panel, in game pixels. 0 (the default) is clear glass,
                             --shaded instead of blurred: the backdrop is bent by the lens and lit. Raise it for frosted glass
guiglass.backblur = 2        --the blur guiglass.blurbehind puts over a whole canvas (the pause menu's background), in game pixels
guiglass.downsample = nil    --the backdrop is blurred at 1/downsample size. nil: at the game's own resolution
                             --(1/scale), so it costs the same however big the window is
guiglass.refraction = 2.4    --how far the edges bend the backdrop, in game pixels
guiglass.separation = 2      --the separator shader's colour split along the sides and corners, in game pixels: red is read this far
                             --out of line, blue this far the other way, green on the line (0: off)
guiglass.tintstrength = 0.5  --how much of the element's fill colour is laid over the blurred backdrop
guiglass.clarity = 0.6       --scales the tint of every element except bases (the editor's background pane): lower is clearer
guiglass.shine = 1           --how strongly the curved edge catches the light (0: off)
--Reduce transparency (accessibility) turns every panel into opaque glass: see guiglass.panel. Once it's fully faded in
--it counts as "flat" (guiglass.mode), so nothing is blurred and the frame is never drawn on a canvas for the glass to read
guiglass.opaquealpha = 150   --the opacity (0-255) of an opaque glass pane's fill (see opaquepane)
guiglass.fadetime = 0.25    --how long the glass takes to change when reduce transparency or increase contrast is toggled

local PRESS_STRETCH = 1.18 --scale x while held (scale y is 1/this, so the area stays the same)
local PRESS_TIME = 0.2
local SPRING_K = 600       --jelly stiffness
local SPRING_D = 5.5       --jelly damping (lower wobbles longer)
local MAGNET_PULL = 0.05   --how much of the distance to the mouse the element leans
local MAGNET_MAX = 1/32    --at most this much of the element's diagonal (a quarter of the centre-to-corner distance)
local MAGNET_SPEED = 14    --lerp speed of the lean (per second)

local blurshader, glassshader, mesh, dummy
local sentimage --the backdrop the glass shader has now
local sentshine --the shine the glass shader has now
local NOSCALE, NOCLAMP = {0, 0}, {0, 0, 0, 0}
local u = {{0, 0, 0, 0}, {0, 0, 0, 0}, {0, 0, 0, 0}, {0, 0, 0, 0}, {0, 0, 0, 0}, {0, 0, 0, 0}, {0, 0, 0, 0}}
local function setu(i, a, b, c, d)
	local t = u[i]
	t[1], t[2], t[3], t[4] = a, b, c, d
end
local supported = true
local pressuniform = {0, 0, 0}
local state = setmetatable({}, {__mode = "k"}) --per element motion, dropped with the element

local blurcode = [[
extern vec2 dir;
extern vec4 region;
extern float sigma;
//gaussian blur along dir. Neighbouring taps are read in pairs through the linear filter, so 13 reads cover 25 taps
vec4 effect(vec4 color, Image tex, vec2 uv, vec2 sc)
{
	float s2 = max(sigma*sigma, 0.0001);
	vec4 sum = Texel(tex, clamp(uv, region.xy, region.zw));
	float wsum = 1.0;
	for (int k = 0; k < 6; k++) {
		float i1 = float(2*k + 1);
		float i2 = i1 + 1.0;
		float w1 = exp(-0.5*i1*i1/s2);
		float w2 = exp(-0.5*i2*i2/s2);
		if (w1 < 0.002) {
			break; //the rest weigh nothing
		}
		float w = w1 + w2;
		float off = (i1*w1 + i2*w2)/max(w, 0.000001);
		sum += Texel(tex, clamp(uv + dir*off, region.xy, region.zw))*w;
		sum += Texel(tex, clamp(uv - dir*off, region.xy, region.zw))*w;
		wsum += 2.0*w;
	}
	return sum/wsum;
}
]]

local glasscode = [[
extern Image backdrop;
//u[0]: uv per target pixel in the blurred copy (xy), element size in local pixels (zw)
//u[1]: uv rectangle the blurred copy covers
//u[2]: tint rgb, strength      u[3]: rim rgb, strength
//u[4]: margin (the mesh reaches this far around the element, for the shadow), radius, aa (local pixels per target
//      pixel, for smooth edges), refraction (target pixels)
//u[5]: bezel (how far in from the edge the lens bends), shadow, opacity without a backdrop, has a backdrop (0/1)
//u[6]: uv offset of the blurred copy (xy), for a backdrop drawn moved on the target (see guiglass.readfrom), the
//      separator split (target pixels)
extern vec4 u[7];
extern float shine;
//light where the glass is pressed: position from the centre (xy, local pixels), strength (z)
extern vec3 press;

float sdbox(vec2 p, vec2 b, float r)
{
	vec2 q = abs(p) - b + r;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

//Light on the body of the glass, whatever is behind it: a soft window reflection streaking in from the top left and a
//fainter bounce at the bottom right (p is the position from the centre, hb half the size). Both run along the panel's
//diagonal, scaled by its own size, so every panel gets the same look
vec3 bodylight(vec2 p, vec2 hb, vec2 size)
{
	float s = dot(p/hb, vec2(0.7071, 0.7071));
	float streak = exp(-pow((s + 0.95)*2.3, 2.0))*0.075 + exp(-pow((s - 0.95)*2.6, 2.0))*0.03;
	//a little darker toward the bottom, like the glass is thicker there
	float thick = (p.y/max(size.y, 1.0))*0.07;
	return vec3(streak - thick);
}

float presslight(vec2 p, vec2 size)
{
	float radius = max(min(size.x, size.y)*1.2, 1.0);
	vec2 v = (p - press.xy)/radius;
	return press.z*(0.04 + 0.16*exp(-dot(v, v)));
}

vec4 effect(vec4 color, Image tex, vec2 tc, vec2 sc)
{
	vec2 size = u[0].zw;
	float margin = u[4].x;
	float aa = u[4].z;
	vec2 hb = size*0.5;
	vec2 p = tc*(size + 2.0*margin) - margin - hb;
	float r = min(u[4].y, min(hb.x, hb.y));
	vec2 q = abs(p) - hb + r;
	float d = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
	float inside = clamp(0.5 - d/aa, 0.0, 1.0);

	//outside the shape there's only the soft shadow
	if (inside <= 0.0) {
		float ds = sdbox(p - vec2(0.0, margin*0.3), hb, r);
		return vec4(0.0, 0.0, 0.0, u[5].y*exp(-max(ds, 0.0)/max(margin*0.4, 0.001)))*color;
	}

	float depth = max(-d, 0.0);
	float bezel = u[5].x;
	vec4 tint = u[2];
	float sheen = 0.07*(1.0 - clamp((p.y + hb.y)/max(size.y, 1.0), 0.0, 1.0));

	//the middle, past the bent edge: just the backdrop, tinted and lit (most of a big panel's pixels)
	if (depth > bezel) {
		vec4 sg = vec4(0.0);
		if (u[5].w > 0.0) {
			sg = Texel(backdrop, clamp(sc*u[0].xy + u[6].xy, u[1].xy, u[1].zw));
		}
		float bda = sg.a*u[5].w;
		vec3 bd = sg.rgb/max(sg.a, 0.002);
		float lum = dot(bd, vec3(0.299, 0.587, 0.114));
		bd = clamp(mix(vec3(lum), bd, 1.15), 0.0, 1.0);
		vec3 col = mix(tint.rgb, mix(bd, tint.rgb, tint.a), bda) + vec3(sheen) + bodylight(p, hb, size) + vec3(presslight(p, size));
		float a = mix(u[5].z, 1.0, bda);
		return vec4(clamp(col, 0.0, 1.0), a*inside)*color;
	}

	//near the edge: the lens, the colour split and the rim
	//(only on the antialiased rim: everywhere else inside is 1, so it would be multiplied away)
	float sh = 0.0;
	if (inside < 1.0) {
		float ds = sdbox(p - vec2(0.0, margin*0.3), hb, r);
		sh = u[5].y*exp(-max(ds, 0.0)/max(margin*0.4, 0.001))*(1.0 - inside);
	}

	//the edge's direction, straight from the shape
	vec2 sp = sign(p);
	vec2 n;
	if (q.x > 0.0 && q.y > 0.0) {
		n = normalize(q)*sp;
	} else if (q.x > q.y) {
		n = vec2(sp.x, 0.0);
	} else {
		n = vec2(0.0, sp.y);
	}

	float edge = 1.0 - smoothstep(0.0, bezel, depth);
	float lens = edge*edge;

	//the corners bend and split more than the sides: how far into a corner's arc this is (0 along a straight side,
	//1 right in the corner), starting half a radius before the arc so the sides run into it smoothly
	float corner = clamp(1.0 + min(q.x, q.y)/max(r*0.5, 0.001), 0.0, 1.0);
	corner = corner*corner*(3.0 - 2.0*corner);
	float cornerboost = 1.0 + 0.6*corner;

	//blurred backdrop, bent at the edges
	vec2 off = -n*lens*cornerboost*u[4].w;
	vec2 base = (sc + off)*u[0].xy + u[6].xy;
	vec4 sg = vec4(0.0);
	vec3 bd = vec3(0.0);
	if (u[5].w > 0.0) {
		sg = Texel(backdrop, clamp(base, u[1].xy, u[1].zw));
		bd = sg.rgb;
		//the separator shader (seperator.frag) around the sides and corners: red is read one way off the bent
		//backdrop, blue the other way, green stays. Here the way is across the edge (n), so on the left and right
		//sides it's sideways, like the shader's, on the top and bottom it's up and down, and it fans out around
		//the corners. It follows the edge's falloff but a wider one than the bend (edge, not lens), so the fringe
		//is a band along the edge, and is stronger in the corners
		float split = edge*cornerboost*u[6].z;
		if (split > 0.01) {
			vec2 so = n*split*u[0].xy;
			vec4 sr = Texel(backdrop, clamp(base + so, u[1].xy, u[1].zw));
			vec4 sb = Texel(backdrop, clamp(base - so, u[1].xy, u[1].zw));
			bd.r = sr.r*sg.a/max(sr.a, 0.002);
			bd.b = sb.b*sg.a/max(sb.a, 0.002);
		}
	}
	float bda = sg.a*u[5].w;
	bd = bd/max(sg.a, 0.002);
	float lum = dot(bd, vec3(0.299, 0.587, 0.114));
	bd = clamp(mix(vec3(lum), bd, 1.15), 0.0, 1.0);

	vec3 col = mix(tint.rgb, mix(bd, tint.rgb, tint.a), bda);
	float a = mix(u[5].z, 1.0, bda);

	//the bent edge of real glass throws light away from the eye, so the band just inside the rim is a little darker,
	//the corners most. Then the body's light, the sheen from the top and the glow along the inside of the edge
	col *= 1.0 - 0.15*lens*cornerboost;
	col += vec3(sheen) + bodylight(p, hb, size) + vec3(presslight(p, size));
	col += vec3(0.10)*pow(edge, 4.0)*cornerboost;

	//specular rim, lit from the top left, a softer bounce on the bottom right
	vec4 rim = u[3];
	vec2 light = vec2(-0.5432, -0.8396);
	float ld = dot(n, light);
	float lp = max(ld, 0.0);
	float ln = max(-ld, 0.0);
	float spec = 0.35 + 0.65*lp*sqrt(lp) + 0.45*ln*ln;
	float band = 1.0 - smoothstep(0.0, aa*1.6, depth);
	col = mix(col, rim.rgb, clamp(band*rim.a*spec, 0.0, 1.0));
	col += rim.rgb*(1.0 - smoothstep(0.0, bezel*0.7, depth))*0.10*rim.a*spec;
	a = max(a, band*rim.a*spec);

	//3D shine: the bezel is a rounded edge (a quarter circle from the flat top down to the rim), lit from the top left.
	//Its normal leans out by x across the bezel, so the curve facing the light catches a soft highlight, the side facing
	//away darkens a little, and the steepest part reflects a little more (fresnel). The flat middle's lighting is taken
	//off, so everything past the bezel stays as it is.
	if (shine > 0.0) {
		float x = clamp(1.0 - depth/max(bezel, 0.0001), 0.0, 1.0);
		vec3 N = vec3(n*x, sqrt(max(1.0 - x*x, 0.0)));
		const vec3 L = vec3(-0.4342, -0.6513, 0.6224); //normalize(-0.4, -0.6, 0.5734): top left, towards the viewer
		const vec3 H = vec3(-0.2410, -0.3615, 0.9007); //normalize(L + view)
		float nh = max(dot(N, H), 0.0);
		float s = nh*nh; s *= s; s *= s; s *= s; s *= s; //nh^32: a soft but tight highlight
		float flat_s = 0.0352;                          //H.z^32, what the flat top gets
		float highlight = max(s - flat_s, 0.0);
		float shade = dot(N, L) - L.z;                  //>0 facing the light, <0 facing away
		float fres = x*x*x;
		//smart: less over a bright backdrop (it would blow out), more while hovered (the rim is brighter then)
		float bright = dot(col, vec3(0.299, 0.587, 0.114));
		float amount = shine*(1.0 - 0.55*bright)*(0.6 + 0.6*rim.a);
		col += vec3(1.0)*highlight*0.55*amount;
		col *= 1.0 + clamp(shade, -1.0, 0.4)*0.14*shine;
		col += mix(vec3(1.0), rim.rgb, 0.5)*fres*0.06*amount;
		a = max(a, highlight*0.55*amount);
	}

	float ga = a*inside;
	float outa = ga + sh*(1.0 - ga);
	return vec4(clamp(col, 0.0, 1.0)*ga/max(outa, 0.0001), outa)*color;
}
]]

local function send(shader, name, ...)
	if shader:hasUniform(name) then
		shader:send(name, ...)
	end
end

function guiglass.load()
	local ok, err = pcall(function()
		blurshader = love.graphics.newShader(blurcode)
		glassshader = love.graphics.newShader(glasscode)
	end)
	if not ok then
		print("liquid glass: shaders unavailable, falling back to plain panels (" .. tostring(err) .. ")")
		supported = false
		return
	end
	mesh = love.graphics.newMesh({{0, 0, 0, 0}, {1, 0, 1, 0}, {1, 1, 1, 1}, {0, 1, 0, 1}}, "fan", "static")
	local data = love.image.newImageData(1, 1)
	data:setPixel(0, 0, 0, 0, 0, 0)
	dummy = love.graphics.newImage(data)
end

--Blurred copies of the canvases glass is drawn on. Each canvas is blurred at the frame's first panel on it, before
--any glass is on it, and every panel after that reads the same copy. It's never blurred again in the middle of a
--frame, so a blur never has glass in it (the editor's big background pane, say). Only clearing the canvas makes the
--next panel blur it again. Nothing is kept from one frame to the next.
local backdrops = setmetatable({}, {__mode = "k"}) --canvas → {a, b, w, h, frame}
local frame = 0 --every love.graphics.present() starts a new frame

local framebackdrop = false

local pushed = {} --the elements being drawn between guiglass.push and guiglass.pop, innermost last
--each element's shape on screen (see guiglass.hit)
local shapes = setmetatable({}, {__mode = "k"}) --element → {frame, ox, oy, ux, uy, vx, vy, w, h, r}

local function recordshape(x, y, w, h, r)
	local el = pushed[#pushed]
	if not el then
		return
	end
	local sh = shapes[el]
	if sh and sh.frame == frame then
		return --only the first panel: the element's own body, not what's drawn inside it
	end
	sh = sh or {}
	shapes[el] = sh
	local ox, oy = love.graphics.transformPoint(x, y)
	local ax, ay = love.graphics.transformPoint(x+w, y)
	local bx, by = love.graphics.transformPoint(x, y+h)
	sh.frame = frame
	sh.ox, sh.oy = ox, oy
	sh.ux, sh.uy = ax-ox, ay-oy --the panel's x axis on screen, w long
	sh.vx, sh.vy = bx-ox, by-oy --and its y axis, h long
	sh.w, sh.h, sh.r = w, h, math.min(r or 0, w/2, h/2)
end
guiglass.recordshape = recordshape
local lastbackdropframe = -math.huge --the last frame glass wanted a blurred backdrop

guiglass.debug = false --true: shows the glass state in the top left corner
local dbg = {with = 0, without = 0, nosrc = 0, src = "-"}
local dbgshown = {}

local present = love.graphics.present
function love.graphics.present(...)
	if guiglass.debug then
		dbgshown.text = string.format("glass: %s  backdrop %d  none %d  nosrc %d  src %s  wantscanvas %s",
			guiglass.mode(), dbg.with, dbg.without, dbg.nosrc, dbg.src, tostring(guiglass.wantscanvas()))
		love.graphics.push("all")
		love.graphics.setCanvas()
		love.graphics.origin()
		love.graphics.setScissor()
		love.graphics.setShader()
		love.graphics.setColor(0, 0, 0, 200)
		love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), 14)
		love.graphics.setColor(255, 255, 0, 255)
		love.graphics.print(dbgshown.text, 2, 0)
		love.graphics.pop()
	end
	dbg.with, dbg.without, dbg.nosrc, dbg.src = 0, 0, 0, "-"
	frame = frame + 1
	if framebackdrop then
		lastbackdropframe = frame
	end
	framebackdrop = false
	return present(...)
end

--whether love.draw should draw the frame on a canvas first, so glass can read it back: only while glass wants a
--blurred backdrop (it's checked before the frame, so it goes by the last frames: a GUI showing up is plain for its
--first frame), never in flat
function guiglass.wantscanvas()
	return guiglass.mode() ~= "flat" and frame - lastbackdropframe < 30
end

--Toggling reduce transparency or increase contrast eases the glass from how it was to how it is now (ease_out_quad,
--over guiglass.fadetime), instead of switching straight away. Each one is a number from 0 (off) to 1 (on). A toggle in
--the middle of an ease starts a new one from wherever it got to, and the first look at one starts it where it is
local fades = {opaque = {}, contrast = {}}

local function fadeto(f, target)
	local now = love.timer.getTime()
	if f.target == nil then
		f.from, f.target, f.start = target, target, now - guiglass.fadetime
	end
	local p = math.min(math.max((now - f.start)/math.max(guiglass.fadetime, 0.0001), 0), 1)
	local value = f.from + (f.target - f.from)*ease_out_quad(p)
	if target ~= f.target then
		f.from, f.target, f.start = value, target, now
	end
	return value
end

--how opaque the glass is: 0 is liquid glass, 1 is opaque glass (reduce transparency)
function guiglass.opaque()
	local target = 0
	if accessibility.reducetransparency then
		target = 1
	end
	return fadeto(fades.opaque, target)
end

--how much increase contrast (accessibility) shows: 0 is off, 1 is on
function guiglass.contrast()
	local target = 0
	if accessibility and accessibility.increasecontrast then
		target = 1
	end
	return fadeto(fades.contrast, target)
end

--the quality in use now
function guiglass.mode()
	if not guiglass.enabled or guiglass.opaque() >= 1 then
		return "flat"
	end
	return guiglass.quality
end

--Glass drawn on a canvas that started out transparent (a page drawn on its own canvas for a slide, the editor menu
--while it zooms in...) has nothing behind it on that canvas: what it goes over is on the canvas that was being drawn
--to before. So the canvas that was set before each canvas is remembered, and so is whether it was cleared to
--transparent, and such glass reads its backdrop from there.
local parentcanvas = setmetatable({}, {__mode = "k"}) --canvas → the canvas that was set before it
local transparent = setmetatable({}, {__mode = "k"})  --canvas → true when it was last cleared to transparent
local ownscratch = setmetatable({}, {__mode = "k"})   --the blurred copies themselves

local function firstcanvas(a)
	if type(a) == "table" then
		a = a[1]
		if type(a) == "table" then
			a = a[1]
		end
	end
	if type(a) == "userdata" then
		return a
	end
	return nil
end

local setcanvas = love.graphics.setCanvas
function love.graphics.setCanvas(...)
	local before = love.graphics.getCanvas()
	local after = firstcanvas((...))
	--switching back to the canvas before was entered from doesn't make before its parent
	local returning = before and parentcanvas[before] == after
	if after and after ~= before and not ownscratch[after] and not returning then
		parentcanvas[after] = before
	end
	return setcanvas(...)
end

local clear = love.graphics.clear
function love.graphics.clear(...)
	local canvas = love.graphics.getCanvas()
	if canvas then
		if backdrops[canvas] then
			backdrops[canvas].frame = -1
		end
		local n = select("#", ...)
		local a = select(4, ...)
		transparent[canvas] = (n == 0) or (type(a) == "number" and a == 0)
	end
	return clear(...)
end

--the canvas a panel drawn on canvas should read its backdrop from
local function backdropsource(canvas)
	local depth = 0
	while canvas and transparent[canvas] and parentcanvas[canvas] and depth < 8 do
		local parent = parentcanvas[canvas]
		--only one the same size, so a spot on one is the same spot on the other
		if parent:getWidth() ~= canvas:getWidth() or parent:getHeight() ~= canvas:getHeight() then
			break
		end
		canvas = parent
		depth = depth + 1
	end
	return canvas
end

--the blurred copy of src for a panel drawn on it, or nil
local function getbackdrop(src, sigma)
	sigma = sigma or guiglass.blur
	local sw, sh = src:getDimensions()
	local ds = guiglass.downsample or scale
	local rw, rh = math.ceil(sw/ds), math.ceil(sh/ds)
	local bd = backdrops[src]
	if bd and bd.ds == ds and bd.w == rw and bd.h == rh and bd.frame == frame and bd.sigma == sigma then
		--already blurred this frame, before any glass went on it
		return bd
	end
	if not bd or bd.w ~= rw or bd.h ~= rh then
		local ok, a = pcall(love.graphics.newCanvas, rw, rh)
		local ok2, b = pcall(love.graphics.newCanvas, rw, rh)
		if not (ok and ok2) then
			return nil
		end
		a:setFilter("linear", "linear")
		b:setFilter("linear", "linear")
		ownscratch[a], ownscratch[b] = true, true
		bd = {a = a, b = b, w = rw, h = rh}
		backdrops[src] = bd
	end

	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setBlendMode("replace", "premultiplied")
	love.graphics.setColor(255, 255, 255, 255)

	--copy the canvas, shrunk
	love.graphics.setCanvas(bd.a)
	love.graphics.draw(src, 0, 0, 0, rw/sw, rh/sh)

	--blur it across, then down (clear glass, with no blur, reads the sharp copy as it is)
	bd.region = {0.5/rw, 0.5/rh, 1-0.5/rw, 1-0.5/rh}
	if sigma > 0.05 then
		send(blurshader, "region", bd.region)
		send(blurshader, "sigma", sigma*scale/ds)
		send(blurshader, "dir", {1/rw, 0})
		love.graphics.setCanvas(bd.b)
		love.graphics.setShader(blurshader)
		love.graphics.draw(bd.a, 0, 0)
		send(blurshader, "dir", {0, 1/rh})
		love.graphics.setCanvas(bd.a)
		love.graphics.draw(bd.b, 0, 0)
	end
	love.graphics.pop()

	bd.frame = frame
	bd.sigma = sigma
	bd.ds = ds
	bd.scale = {1/sw, 1/sh} --uv per target pixel
	return bd
end

--blurs everything drawn so far on the current canvas, with the same blur the glass reads, over the whole canvas and faded
--in by alpha (0-1). For the layer behind something that covers the screen, like the pause menu. Glass drawn after it
--reads the blurred picture. Returns false when there's no blur to draw: flat quality, no canvas to read yet (its first
--frame without a resizable window), or reduce transparency (accessibility), which takes the blur away from glass too.
--While reduce transparency eases in or out, the blur fades with it
function guiglass.blurbehind(alpha)
	if supported and not glassshader then
		guiglass.load()
	end
	alpha = (alpha or 1)*(1 - guiglass.opaque())
	if alpha <= 0 or not supported or guiglass.mode() == "flat" then
		return false
	end
	framebackdrop = true --(keeps the frame on a canvas, so there's something to read)
	local src = backdropsource(love.graphics.getCanvas())
	if not (src and src.getDimensions) then
		return false
	end
	local bd = backdrops[src]
	if bd then
		bd.frame = -1 --blur what's there now, not a copy from earlier in the frame
	end
	bd = getbackdrop(src, guiglass.backblur)
	if not bd then
		return false
	end
	local sw, sh = src:getDimensions()
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setBlendMode("alpha")
	love.graphics.setColor(255, 255, 255, 255*alpha)
	love.graphics.draw(bd.a, 0, 0, 0, sw/bd.w, sh/bd.h)
	love.graphics.pop()
	bd.frame = -1 --glass drawn after this reads the blurred picture, not the copy from before it
	return true
end

--Glass drawn straight on the window has nothing to read, since the window can't be read back. guiglass.readfrom lets it
--read a canvas that's already been drawn on the window instead: src is that canvas, drawn at ox, oy (target pixels)
--and scaled by kx, ky (target pixels per canvas pixel). Every panel until guiglass.readfrom() (with nothing) reads src's
--blur at the spot under it, and its edges bend by guiglass.refraction and split by guiglass.separation canvas pixels. The Android buttons use it to
--read the game's canvas, a fraction of the window's size, so the blur costs the same however big the screen is.
--src is blurred again the first time a panel reads it after this, so the glass shows everything that's on it by now
local readsrc --{canvas, kx, ky, ox, oy, fresh}, or nil
local readscale, readoffset = {0, 0}, {0, 0}

--unit (1 by default) is how many of src's pixels a game pixel is, for a src drawn at the game's scale: the edge bend and
--the colour split are in game pixels, so they're multiplied by it
function guiglass.readfrom(src, kx, ky, ox, oy, unit)
	if not src then
		readsrc = nil
		return
	end
	readsrc = {canvas = src, kx = kx or 1, ky = ky or kx or 1, ox = ox or 0, oy = oy or 0, unit = unit or 1, fresh = true}
end

local function tocolor(c, fallback)
	c = c or fallback
	return (c[1] or 0)/255, (c[2] or 0)/255, (c[3] or 0)/255
end

--Opaque glass (reduce transparency): a plain pane in the element's own colour (black
--unless it has one), filled at guiglass.opaquealpha, with none of the glass: no blur, no lit rim, shine or sheen along
--the edge, and no shadow. Its edge is a flat line a game pixel wide in its rim colour instead (at the rim's own
--strength, not guiglass.opaquealpha), so a black element still shows on a black pane behind it. Pills (highlights and
--dividers drawn on another panel) keep their own see-through colour and get no line. It's drawn inside guiglass.push
--like glass, so it leans, grows, squashes and wobbles the same, and the element's shape is still what the mouse is
--tested against. c holds the colours guiglass.panel worked out
local function opaquepane(x, y, w, h, r, c, alpha)
	if pushed[1] then
		recordshape(x, y, w, h, r)
	end
	local opacity = guiglass.opaquealpha/255
	if c.pill then
		opacity = c.glassalpha
	end
	local cr, cg, cb, ca = love.graphics.getColor()
	love.graphics.setColor(c.tr*255, c.tg*255, c.tb*255, 255*alpha*opacity)
	love.graphics.rectangle("fill", x, y, w, h, r)
	if not c.pill and c.rimstrength > 0 then
		local lw = math.min(scale, w/2, h/2)
		local oldlw = love.graphics.getLineWidth()
		love.graphics.setLineWidth(lw)
		love.graphics.setColor(c.rr*255, c.rg*255, c.rb*255, 255*alpha*math.min(1, c.rimstrength))
		love.graphics.rectangle("line", x+lw/2, y+lw/2, w-lw, h-lw, math.max(0, (r or 0)-lw/2))
		love.graphics.setLineWidth(oldlw)
	end
	love.graphics.setColor(cr, cg, cb, ca)
end

--how far a panel's soft shadow reaches past its edges (local pixels). A scissor around a panel needs this much room
--on every side the shadow should show on: a scissor cut right at the panel's edges keeps only the shadow in its
--corners, outside the rounded shape, so the panel looks like a full rectangle
function guiglass.shadowmargin()
	return math.max(2, scale*2.5)
end

--Draws a glass panel in the current coordinates (like love.graphics.rectangle("fill", x, y, w, h, r)).
--o (all optional):
--	tint = {r, g, b}       fill colour laid over the backdrop (0-255), black by default
--	tintstrength = 0-1     how much of it (guiglass.tintstrength by default)
--	rim = {r, g, b}        edge highlight colour, white by default
--	rimstrength = 0-1      edge highlight strength (0.55 by default)
--	alpha = 0-1            fades the whole panel
--	shadow = 0-1 or false  shadow opacity (0.28 by default)
--	nobackdrop = true      just a tinted pane: cheaper, for things inside another panel (highlights, pills)
--	glassalpha = 0-1       opacity of the pane where there is no backdrop to read
--	solid = true           the tint is shown as it is, not made clearer by guiglass.clarity (colour swatches)
--	base = true            other glass sits on it (a slider's track). Kept for the callers; every panel reads the
--	                       blur from before any glass now, so it changes nothing
function guiglass.panel(x, y, w, h, r, o)
	if supported and not glassshader then
		guiglass.load()
	end
	o = o or {}
	local alpha = o.alpha or 1
	if w <= 0 or h <= 0 or alpha <= 0 then
		return
	end
	local tr, tg, tb = tocolor(o.tint, {0, 0, 0})
	local rr, rg, rb = tocolor(o.rim, {255, 255, 255})

	--accessibility: increase contrast makes panels darker and their rims and highlights stronger (like iOS), eased in and
	--out with guiglass.contrast. Pills (nobackdrop: highlights, dividers) keep their own see-through look, but get
	--stronger with it
	local nobackdrop = o.nobackdrop
	local glassalpha = o.glassalpha or 0.82
	local tintstrength = o.tintstrength or guiglass.tintstrength
	local rimstrength = o.rimstrength or 0.55
	local pill = o.nobackdrop
	local contrast = guiglass.contrast()
	if contrast > 0 then
		rimstrength = lerp(rimstrength, math.min(1, rimstrength*1.5 + 0.3), contrast)
		rr, rg, rb = rr + (1-rr)*0.4*contrast, rg + (1-rg)*0.4*contrast, rb + (1-rb)*0.4*contrast
		if pill then
			glassalpha = lerp(glassalpha, math.min(1, glassalpha*1.6), contrast)
		elseif not o.solid then
			tintstrength = lerp(tintstrength, math.max(tintstrength, 0.75), contrast)
			glassalpha = lerp(glassalpha, math.max(glassalpha, 0.92), contrast)
		end
	end

	--accessibility: reduce transparency makes the glass opaque (see opaquepane). While it
	--eases in or out, the glass fades out as the opaque pane fades in over it, and back
	local opaque = guiglass.opaque()
	local colours
	if opaque > 0 then
		colours = {tr = tr, tg = tg, tb = tb, rr = rr, rg = rg, rb = rb, rimstrength = rimstrength, glassalpha = glassalpha,
			pill = pill}
		if opaque >= 1 then
			opaquepane(x, y, w, h, r, colours, alpha)
			return
		end
	end
	local glassfade = alpha
	alpha = alpha*(1 - opaque)

	if not supported then
		local cr, cg, cb, ca = love.graphics.getColor()
		love.graphics.setColor(rr*255, rg*255, rb*255, 255*alpha*rimstrength)
		love.graphics.rectangle("fill", x, y, w, h, r)
		love.graphics.setColor(tr*255, tg*255, tb*255, 255*alpha*glassalpha)
		love.graphics.rectangle("fill", x+scale, y+scale, w-2*scale, h-2*scale, r*0.7)
		love.graphics.setColor(cr, cg, cb, ca)
		if colours then
			opaquepane(x, y, w, h, r, colours, glassfade*opaque)
		end
		return
	end

	local shadowamount = o.shadow
	if shadowamount == nil then
		shadowamount = 0.28
	elseif shadowamount == false then
		shadowamount = 0
	end
	local margin = 0
	if shadowamount > 0 then
		margin = guiglass.shadowmargin()
	end

	--where the panel lands on the render target
	local x0, y0 = love.graphics.transformPoint(x-margin, y-margin)
	local x1, y1 = love.graphics.transformPoint(x+w+margin, y-margin)
	local x2, y2 = love.graphics.transformPoint(x+w+margin, y+h+margin)
	local x3, y3 = love.graphics.transformPoint(x-margin, y+h+margin)
	local minx, maxx = math.min(x0, x1, x2, x3), math.max(x0, x1, x2, x3)
	local miny, maxy = math.min(y0, y1, y2, y3), math.max(y0, y1, y2, y3)

	--skip it entirely when the scissor hides it
	local scx, scy, scw, sch = love.graphics.getScissor()
	if scx and (maxx <= scx or minx >= scx+scw or maxy <= scy or miny >= scy+sch) then
		return
	end

	local ox, oy = love.graphics.transformPoint(0, 0)
	local ux, uy = love.graphics.transformPoint(1, 0)
	local vx, vy = love.graphics.transformPoint(0, 1)
	local unit = math.min(math.sqrt((ux-ox)^2+(uy-oy)^2), math.sqrt((vx-ox)^2+(vy-oy)^2))
	local aa = 1/math.max(unit, 0.001)

	local hasbackdrop = 0
	local backdrop
	local uvscale, uvclamp, uvoffset = NOSCALE, NOCLAMP, NOSCALE
	local refraction = guiglass.refraction*scale
	local separation = guiglass.separation*scale
	local src
	if readsrc then
		src = readsrc.canvas
	else
		src = backdropsource(love.graphics.getCanvas())
	end
	if pushed[1] then
		recordshape(x, y, w, h, r)
	end
	local wants = guiglass.mode() ~= "flat" and not nobackdrop
	if wants and not readsrc then
		framebackdrop = true
	end
	if wants and src and src.getDimensions then
		if readsrc and readsrc.fresh then
			--blur what's on it now, not a copy from earlier in the frame
			if backdrops[src] then
				backdrops[src].frame = -1
			end
			readsrc.fresh = false
		end
		backdrop = getbackdrop(src)
		if backdrop then
			hasbackdrop = 1
			uvscale = backdrop.scale
			uvclamp = backdrop.region
			if readsrc then
				--a target pixel is 1/k of a canvas pixel, starting at the canvas's corner on the target
				local sw, sh = src:getDimensions()
				readscale[1], readscale[2] = 1/(readsrc.kx*sw), 1/(readsrc.ky*sh)
				readoffset[1], readoffset[2] = -readsrc.ox/(readsrc.kx*sw), -readsrc.oy/(readsrc.ky*sh)
				uvscale, uvoffset = readscale, readoffset
				refraction = guiglass.refraction*readsrc.unit*math.min(readsrc.kx, readsrc.ky)
				separation = guiglass.separation*readsrc.unit*math.min(readsrc.kx, readsrc.ky)
			end
		end
	end
	if guiglass.debug and wants then
		if backdrop then
			dbg.with = dbg.with + 1
			dbg.src = src:getWidth() .. "x" .. src:getHeight() .. (transparent[src] and " transparent" or "")
		elseif not src then
			dbg.nosrc = dbg.nosrc + 1
		else
			dbg.without = dbg.without + 1
		end
	end

	--every setting goes in one send (u in the shader), with its tables reused
	local tint = tintstrength
	if not (o.base or o.solid) then
		tint = tint*guiglass.clarity
	end
	setu(1, uvscale[1], uvscale[2], w, h)
	setu(2, uvclamp[1], uvclamp[2], uvclamp[3], uvclamp[4])
	setu(3, tr, tg, tb, tint)
	setu(4, rr, rg, rb, rimstrength)
	setu(5, margin, r or 0, aa, refraction)
	--the bent edge: about 0.4 of a small panel, but never more than 8 game pixels (a big panel bends at its edge,
	--and its middle is cheap to draw)
	local bezel = math.min(math.max(3*scale, math.min(w, h)*0.4), math.min(w, h)*0.5, 8*scale)
	setu(6, bezel, shadowamount, glassalpha, hasbackdrop)
	setu(7, uvoffset[1], uvoffset[2], separation, 0)
	local shader = glassshader
	local image = dummy
	if backdrop then
		image = backdrop.a
	end
	if image ~= sentimage then
		shader:send("backdrop", image)
		sentimage = image
	end
	if guiglass.shine ~= sentshine then
		shader:send("shine", guiglass.shine)
		sentshine = guiglass.shine
	end
	--the press light: given by the caller (o.press = {x, y, strength} from the panel's corner), or from the pressed
	--element this pane belongs to
	local lx, ly, light = 0, 0, 0
	local el = pushed[#pushed]
	if o.press then
		lx, ly, light = o.press[1] - w/2, o.press[2] - h/2, o.press[3]
	elseif el and not nobackdrop and state[el] and (state[el].light or 0) > 0.001 then
		local px, py = love.graphics.inverseTransformPoint(love.mouse.getPosition())
		lx, ly, light = px - x - w/2, py - y - h/2, state[el].light
	end
	pressuniform[1], pressuniform[2], pressuniform[3] = lx, ly, light
	send(shader, "press", pressuniform)
	shader:send("u", u[1], u[2], u[3], u[4], u[5], u[6], u[7])

	local prevshader = love.graphics.getShader()
	local cr, cg, cb, ca = love.graphics.getColor()
	local bm, am = love.graphics.getBlendMode()
	love.graphics.setBlendMode("alpha")
	love.graphics.setShader(shader)
	love.graphics.setColor(255, 255, 255, 255*alpha)
	love.graphics.draw(mesh, x-margin, y-margin, 0, w+2*margin, h+2*margin)
	love.graphics.setShader(prevshader)
	love.graphics.setBlendMode(bm, am)
	love.graphics.setColor(cr, cg, cb, ca)
	if colours then
		opaquepane(x, y, w, h, r, colours, glassfade*opaque)
	end
end

--a cheap pane for things that sit on top of another panel (a hovered option, a divider...)
function guiglass.pill(x, y, w, h, r, color, rimstrength, alpha)
	guiglass.panel(x, y, w, h, r, {
		nobackdrop = true,
		shadow = false,
		tint = color,
		glassalpha = (color[4] or 255)/255,
		rimstrength = rimstrength or 0.3,
		alpha = alpha,
	})
end

------------------------------------------------------------
-- motion
------------------------------------------------------------

local function ease_out_cubic(t)
	t = math.max(0, math.min(1, t))
	return 1 - (1-t)^3
end

local function getstate(el)
	local st = state[el]
	if not st then
		st = {ox = 0, oy = 0, s = 1, v = 0, hs = 1, phase = "idle", last = love.timer.getTime()}
		state[el] = st
	end
	return st
end
guiglass.state = getstate

--the element was clicked: squash it wide and hold it there
function guiglass.press(el)
	local st = getstate(el)
	st.phase = "press"
	st.t0 = love.timer.getTime()
	st.from = st.s
	el.glassreleased = false
end

--the mouse button came up: the next frame starts the jelly
function guiglass.release(el)
	el.glassreleased = true
end

--Works out an element's motion for this frame. cx, cy is its centre and w, h its size (local pixels),
--hovering whether the mouse is really over it (for the lean and hover growth; a press holds until the button comes up
--wherever the mouse is). o.nomagnet stops the lean, o.hoverscale grows it while hovered. o.held, when it's given,
--says whether the press is still held instead of the mouse buttons (a finger on a touch button, say).
--Returns the lean (ox, oy) and the scale (sx, sy).
function guiglass.motion(el, cx, cy, w, h, hovering, o)
	local st = getstate(el)
	local now = love.timer.getTime()
	local dt = math.min(math.max(now - st.last, 0), 1/20)
	st.last = now

	--magnet: lean towards the mouse, lerped
	local tx, ty = 0, 0
	if hovering and not (o and o.nomagnet) then
		local mx, my
		if el.mousepos then
			mx, my = el:mousepos()
		else
			mx, my = love.mouse.getPosition()
		end
		tx, ty = (mx-cx)*MAGNET_PULL, (my-cy)*MAGNET_PULL
		local maxdistance = math.sqrt(w*w + h*h)*MAGNET_MAX
		local distance = math.sqrt(tx*tx + ty*ty)
		if distance > maxdistance then
			tx, ty = tx*maxdistance/distance, ty*maxdistance/distance
		end
	end
	local f = 1 - math.exp(-dt*MAGNET_SPEED)
	st.ox = lerp(st.ox, tx, f)
	st.oy = lerp(st.oy, ty, f)
	--o.forcescale: grow as if hovered without the mouse there (selected with the keys), so no lean towards the mouse
	local hovertarget = 1
	if (hovering or (o and o.forcescale)) and o and o.hoverscale then
		hovertarget = o.hoverscale
	end
	st.hs = lerp(st.hs, hovertarget, f)

	--press: ease out into the wide squash, and hold it until the mouse button comes up, wherever the mouse is
	--(the button being up at all also counts, in case the release went somewhere else)
	if st.phase == "press" then
		local held
		if o and o.held ~= nil then
			held = o.held
		else
			held = love.mouse.isDown(1) or love.mouse.isDown(2) or love.mouse.isDown(3)
		end
		if el.glassreleased or not held then
			st.phase = "jelly"
			st.v = 0
		else
			st.s = lerp(st.from, PRESS_STRETCH, ease_out_cubic((now - st.t0)/PRESS_TIME))
		end
	end

	--jelly: a bouncy spring back to the normal shape
	if st.phase == "jelly" then
		local steps = 4
		local h2 = dt/steps
		for _ = 1, steps do
			local acc = -SPRING_K*(st.s-1) - SPRING_D*st.v
			st.v = st.v + acc*h2
			st.s = st.s + st.v*h2
		end
		if math.abs(st.s-1) < 0.0005 and math.abs(st.v) < 0.01 then
			st.s, st.v, st.phase = 1, 0, "idle"
		end
	end

	--the press light comes up while held and fades afterwards
	local lighttarget = 0
	if st.phase == "press" then
		lighttarget = 1
	end
	st.light = lerp(st.light or 0, lighttarget, 1 - math.exp(-dt*10))

	--reduce motion (accessibility): the element stays where it is, at its size
	local blend = motion_blend()
	local s = math.max(st.s, 0.2)
	return lerp(st.ox, 0, blend), lerp(st.oy, 0, blend), lerp(s*st.hs, 1, blend), lerp(st.hs/s, 1, blend)
end

--motion as a transform: everything drawn until guiglass.pop() leans, squashes and wobbles with the element
function guiglass.push(el, cx, cy, w, h, hovering, o)
	local ox, oy, sx, sy = guiglass.motion(el, cx, cy, w, h, hovering, o)
	love.graphics.push()
	love.graphics.translate(cx+ox, cy+oy)
	love.graphics.scale(sx, sy)
	love.graphics.translate(-cx, -cy)
	table.insert(pushed, el)
end

function guiglass.pop()
	table.remove(pushed)
	love.graphics.pop()
end

------------------------------------------------------------
-- hover by the element's real shape
------------------------------------------------------------

--The first glass panel an element draws between guiglass.push and guiglass.pop is its shape on screen: where it sits
--after leaning, growing on hover and squashing, with its round corners. guiglass.hit tests the mouse against that, so
--an element counts as hovered exactly while the mouse is on what you see (and stays hovered while it grows towards
--the mouse), instead of on a fixed rectangle.

--whether (mx, my) (render target pixels, like love.mouse.getPosition) is on el's shape as it was last drawn.
--nil when el hasn't been drawn with glass lately (the caller falls back to its own rectangle then)
function guiglass.hit(el, mx, my)
	local sh = shapes[el]
	if not sh or frame - sh.frame > 2 then
		return nil
	end
	--back into the panel's own coordinates
	local det = sh.ux*sh.vy - sh.uy*sh.vx
	if math.abs(det) < 1e-9 then
		return false
	end
	local dx, dy = mx - sh.ox, my - sh.oy
	local s = (dx*sh.vy - dy*sh.vx)/det
	local t = (sh.ux*dy - sh.uy*dx)/det
	local lx, ly = s*sh.w, t*sh.h
	--the rounded box: inside when the distance to its edge is at most 0
	local hw, hh, r = sh.w/2, sh.h/2, sh.r
	local qx = math.abs(lx - hw) - hw + r
	local qy = math.abs(ly - hh) - hh + r
	local outside = math.sqrt(math.max(qx, 0)^2 + math.max(qy, 0)^2) + math.min(math.max(qx, qy), 0) - r
	return outside <= 0
end

------------------------------------------------------------
-- curves for popping things in and out
------------------------------------------------------------

--0 → 1 with a wobble (t in seconds), settles in about two thirds of a second
function guiglass.jellyin(t)
	if t <= 0 then
		return 0
	end
	--reduce motion (accessibility): no bounce. Callers draw this with motion_scale, which fades instead of scaling
	return lerp(1 - math.exp(-t*8)*math.cos(t*17), 1 - math.exp(-t*12), motion_blend())
end

--1 → 0, swelling first (u from 0 to 1)
function guiglass.jellyout(u)
	u = math.max(0, math.min(1, u))
	--reduce motion (accessibility): no swell, just away
	return lerp(1 - (3.4*u*u*u - 2.4*u*u), 1 - u, motion_blend())
end

--the width that goes with a jelly height, so it bulges sideways as it squashes
function guiglass.jellywidth(sy, amount)
	return math.max(0.8, math.min(1.45, 1 - (amount or 0.6)*(sy-1)))
end

--Liquid popups (tooltips and setting descriptions), moved by real springs. One grows the box out of its anchor. The
--other is the jelly the buttons use (SPRING_K, SPRING_D): it stretches the box one way while squashing it the other,
--back and forth until it settles, so it wobbles like a drop of liquid
local POPUP_OPEN_K, POPUP_OPEN_D = 420, 24   --growing: stiffness and damping
local POPUP_CLOSE_K, POPUP_CLOSE_D = 500, 24 --shrinking away
local POPUP_KICK = 9        --a closing popup is pushed outwards first, so it swells before it goes
local POPUP_GONE = 0.05     --a closing popup this small is gone
local POPUP_FADETIME = 0.2  --reduce motion: seconds to fade in or out
local POPUP_OVERSHOOT = 24  --wider or taller popups than this (game pixels) stretch by less, so they stay near their place
local popups = setmetatable({}, {__mode = "k"})

local function springstep(value, velocity, target, k, d, dt)
	local steps = 4
	local h = dt/steps
	for _ = 1, steps do
		velocity = velocity + (-k*(value - target) - d*velocity)*h
		value = value + velocity*h
	end
	return value, velocity
end

--Call every frame while the popup's owner is on screen. key is what it should be about now (anything, or nil for
--nothing). A popup about something else shrinks away before the new one pops out.
--stretch: the shape it comes out with, above 1 wide and flat, below 1 tall and narrow (default 0.7).
--Returns the key to draw (nil: nothing to draw), the scale (sx, sy) and the opacity (0-1)
function guiglass.popup(owner, key, stretch)
	local now = love.timer.getTime()
	local st = popups[owner]
	--new, or not drawn for a while: start from nothing
	if not st or frame - st.frame > 2 then
		st = {p = 0, vp = 0, s = 1, vs = 0, last = now}
		popups[owner] = st
	end
	local dt = math.min(math.max(now - st.last, 0), 1/20)
	st.last, st.frame = now, frame

	if not st.key and key then
		st.key, st.open = key, true
		st.s, st.vs = stretch or 0.7, 0
	end
	if not st.key then
		return nil
	end

	local blend = motion_blend()
	local reduce = blend >= 1 --the springs keep running until the switch to a plain fade is complete
	local open = key == st.key
	if st.open and not open then
		st.vp = st.vp + POPUP_KICK*math.min(st.p, 1)
		st.vs = st.vs + (((stretch or 0.7) > 1) and 3 or -3)
	end
	st.open = open

	if reduce then
		--no springs: motion_scale shows the size as a fade
		local step = dt/POPUP_FADETIME
		st.p = open and math.min(1, st.p + step) or math.max(0, st.p - step)
		st.vp, st.s, st.vs = 0, 1, 0
	else
		local k, d = POPUP_CLOSE_K, POPUP_CLOSE_D
		if open then
			k, d = POPUP_OPEN_K, POPUP_OPEN_D
		end
		st.p, st.vp = springstep(st.p, st.vp, bool2int(open), k, d, dt)
		st.s, st.vs = springstep(st.s, st.vs, 1, SPRING_K, SPRING_D, dt)
	end

	if not open and st.p <= POPUP_GONE then
		st.key, st.p, st.vp = nil, 0, 0
		return nil
	end

	--with reduce motion both sides are st.p and opaque: motion_scale shows that as the fade
	local squash = math.max(st.s, 0.2)
	local alpha = math.max(0, math.min(1, st.p*1.6))
	return st.key, lerp(st.p*squash, st.p, blend), lerp(st.p/squash, st.p, blend), lerp(alpha, 1, blend)
end

--draws a popup's box and its lines of text. x, y, w, h in game pixels, sx, sy and alpha from guiglass.popup. anchor is
--the point it grows out of and wobbles around: "leftcenter", "bottomcenter", or the middle of the box
function guiglass.drawpopup(x, y, w, h, lines, sx, sy, alpha, anchor)
	if alpha <= 0 then
		return
	end
	if sx > 1 then
		sx = 1 + (sx-1)*math.min(1, POPUP_OVERSHOOT/w)
	end
	if sy > 1 then
		sy = 1 + (sy-1)*math.min(1, POPUP_OVERSHOOT/h)
	end
	local ax, ay = x + w/2, y + h/2
	if anchor == "leftcenter" then
		ax = x
	elseif anchor == "bottomcenter" then
		ay = y + h
	end
	love.graphics.push()
	love.graphics.translate(ax*scale, ay*scale)
	motion_scale(math.max(sx, 0.001), math.max(sy, 0.001))
	love.graphics.translate(-ax*scale, -ay*scale)
	guiglass.box(x*scale, y*scale, w*scale, h*scale, 4*scale, alpha, {rimstrength = 0.55})
	love.graphics.setColor(255, 255, 255, 255*alpha)
	local top = (h - (#lines*10 - 2))/2 --the lines in the middle of the box
	for i, line in ipairs(lines) do
		properprintF(line, (x + 3)*scale, (y + top + (i-1)*10)*scale)
	end
	love.graphics.pop()
	love.graphics.setColor(255, 255, 255, 255)
end

--A popup box: glass with a bright rim, where the game used to draw a black box with a white outline (prompts, the
--pause menu, notices...). Same arguments as love.graphics.rectangle("fill", x, y, w, h, r), alpha fades it (0-1).
--o (optional): rim, rimstrength, tintstrength like guiglass.panel
function guiglass.box(x, y, w, h, r, alpha, o)
	o = o or {}
	guiglass.panel(x, y, w, h, r, {
		rim = o.rim or {255, 255, 255},
		rimstrength = o.rimstrength or 0.85,
		tintstrength = o.tintstrength or 0.55,
		alpha = alpha or 1,
		shadow = 0.35,
	})
end

--A window: the glass behind a menu's contents, the same as the panels right of the mappack menu's lists (the mappack
--folder tip and the DLC tip). Where the game used to draw a see-through black rectangle behind a menu (online play,
--the lobby, the options menu, utils, the Course Maker's tool descriptions). x, y, w, h in the current coordinates
--(target pixels), alpha fades it (0-1)
function guiglass.window(x, y, w, h, alpha)
	guiglass.box(x, y, w, h, 4*scale, alpha or 1, {rimstrength = 0.55})
end

------------------------------------------------------------
-- rounded clipping for pictures (mappack icons, minigame graphics)
------------------------------------------------------------

local roundcode = [[
extern vec4 rect;    //the rounded box on the target: left, top, right, bottom (target pixels)
extern float radius; //target pixels
vec4 effect(vec4 color, Image tex, vec2 tc, vec2 sc)
{
	vec4 c = Texel(tex, tc)*color;
	vec2 hb = (rect.zw - rect.xy)*0.5;
	float r = min(radius, min(hb.x, hb.y));
	vec2 q = abs(sc - (rect.xy + rect.zw)*0.5) - hb + r;
	float d = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
	c.a *= clamp(0.5 - d, 0.0, 1.0);
	return c;
}
]]
local roundshader
local roundsupported = true
local roundstack = {}
local roundrect = {0, 0, 0, 0}

--Everything drawn until guiglass.endround() is cut to a box with round corners: x, y, w, h and r in the current
--coordinates (like love.graphics.rectangle). Works with the transform (the frames' press and jelly), no stencil needed.
function guiglass.beginround(x, y, w, h, r)
	if roundsupported and not roundshader then
		local ok, shader = pcall(love.graphics.newShader, roundcode)
		if ok then
			roundshader = shader
		else
			roundsupported = false
		end
	end
	table.insert(roundstack, love.graphics.getShader() or false)
	if not roundshader then
		return
	end
	local x0, y0 = love.graphics.transformPoint(x, y)
	local x1, y1 = love.graphics.transformPoint(x+w, y+h)
	local ox, oy = love.graphics.transformPoint(0, 0)
	local ux, uy = love.graphics.transformPoint(1, 0)
	local vx, vy = love.graphics.transformPoint(0, 1)
	local unit = (math.sqrt((ux-ox)^2+(uy-oy)^2) + math.sqrt((vx-ox)^2+(vy-oy)^2))/2
	roundrect[1], roundrect[2] = math.min(x0, x1), math.min(y0, y1)
	roundrect[3], roundrect[4] = math.max(x0, x1), math.max(y0, y1)
	roundshader:send("rect", roundrect)
	roundshader:send("radius", r*unit)
	love.graphics.setShader(roundshader)
end

function guiglass.endround()
	local previous = table.remove(roundstack)
	if previous then
		love.graphics.setShader(previous)
	else
		love.graphics.setShader()
	end
end

--the corner radius (game pixels) for a picture inset by inset game pixels in a glass button, so its corners
--run alongside the button's (the button's radius is 0.3 of its shorter side)
function guiglass.insetradius(button, inset)
	local bw = 3 + button.width + button.space*2
	local bh = 1 + button.height*10 + button.space*2
	return math.max(1, math.min(bw, bh)*0.3 - inset)
end