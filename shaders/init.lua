--thanks to https://github.com/radgeRayden/future-mari0 0.10.0 port

local supported = true--love.graphics.isSupported and love.graphics.isSupported("canvas") and love.graphics.isSupported("shader")
local supports_npo2 = true --love.graphics.isSupported and love.graphics.isSupported("npot") or false -- on the safe side
if not supported then 
	shaderssupported = false
end

local function FindNextPO2(x)
	return 2 ^ math.ceil(math.log(x)/math.log(2))
end

shaders = {}
shaders.effects = {}
shaders.supported = supported

local function CreateShaderPass()
	local pass = {
		cureffect = "",
		on = false,
		xres = width*16*scale,
		yres = height*16*scale,
	}
	
	function pass:useCanvas(usenpo2)
		local po2xr = usenpo2 and shaders.xres or shaders.po2xres
		local po2yr = usenpo2 and shaders.yres or shaders.po2yres
		
		local c = usenpo2 and self.canvas_npo2 or self.canvas_po2
		
		if not c or c.canvas:getWidth() ~= po2xr or c.canvas:getHeight() ~= po2yr then
			c = {}
			local status, canvas = pcall(love.graphics.newCanvas, po2xr, po2yr)
			if status then
				canvas:setFilter("nearest", "nearest")
				c.canvas = canvas
				c.quad = love.graphics.newQuad(0, 0, shaders.xres, shaders.yres, po2xr, po2yr)
			else
				-- error or something?
				print(string.format("shader error: could not create canvas for %s", self.cureffect or "?"))
				self.on = false
				return
			end
			if usenpo2 then
				self.canvas_npo2 = c
			else
				self.canvas_po2 = c
			end
		elseif self.xres ~= shaders.xres or self.yres ~= shaders.yres then
			c.quad = love.graphics.newQuad(0, 0, shaders.xres, shaders.yres, po2xr, po2yr)
		end
		
		self.xres, self.yres = shaders.xres, shaders.yres
				
		self.defs = {
			["textureSize"] = {po2xr/scale, po2yr/scale},
			-- ["textureSizeReal"] = {po2xr, po2yr},
			["inputSize"] = {shaders.xres/scale, shaders.yres/scale},
			["outputSize"] = {shaders.xres, shaders.yres},
			["time"] = love.timer.getTime()
		}

		self.canvas = c
	end
	
	function pass:predraw()
		if supported and self.on and self.canvas then
			--self.canvas.canvas:clear(love.graphics.getBackgroundColor())
			love.graphics.setCanvas({self.canvas.canvas, stencil=true}) --stencil=true is required for scissored/portal-clipped drawing (love.graphics.stencil)
			love.graphics.clear(love.graphics.getBackgroundColor()) --0.10.0
			return self.canvas.canvas
		end
	end
	
	function pass:postdraw(i)
		local effect = shaders.effects[self.cureffect]
		if supported and self.on and self.cureffect and effect and self.canvas then
			for def in pairs(effect[3]) do
				if self.defs[def] then
					if def == "time" then
						self.defs[def] = love.timer.getTime()
					end
					effect[1]:send(def, self.defs[def])
				end
			end
			if effect.supported == nil then
				effect.supported = pcall(love.graphics.setShader, effect[1])
				if not effect.supported then
					print(string.format("Error setting shader: %s!", self.cureffect))
				end
			elseif effect.supported then
				love.graphics.setShader(effect[1])
			else
				love.graphics.setShader()
			end
			
			--[[if fullscreen then
				if fullscreenmode == "full" then
					love.graphics.draw(self.canvas.canvas, self.canvas.quad, 0, 0, 0, desktopsize.width/(width*16*scale), desktopsize.height/(height*16*scale))
				else
					love.graphics.draw(self.canvas.canvas, self.canvas.quad, 0, touchfrominsidemissing/2, 0, touchfrominsidescaling/scale, touchfrominsidescaling/scale)
				end
			else]]
				if (shaders.passes[1].on and shaders.passes[2].on) and resizable then
					local sx, sy 
					if i == 2 then
						if letterboxfullscreen then
							local cw, ch = (width*16*scale), (height*16*scale)--current size
							local tw, th = winwidth, winheight--target size
							local s
							if cw/tw > ch/th then s = tw/cw
							else s = th/ch end
							love.graphics.draw(self.canvas.canvas, self.canvas.quad, winwidth/2, winheight/2, 0, s, s, cw/2, ch/2)
							return pass
						else
							sx, sy = winwidth/(width*16*scale), (winheight/(height*16*scale))
						end
					else
						sx, sy = 1, 1
					end
					love.graphics.draw(self.canvas.canvas, self.canvas.quad, 0, 0, 0, sx, sy)
				else
					if letterboxfullscreen then
						local cw, ch = (width*16*scale), (height*16*scale)--current size
						local tw, th = winwidth, winheight--target size
						local s
						if cw/tw > ch/th then s = tw/cw
						else s = th/ch end
						love.graphics.draw(self.canvas.canvas, self.canvas.quad, winwidth/2, winheight/2, 0, s, s, cw/2, ch/2)
					else
						love.graphics.draw(self.canvas.canvas, self.canvas.quad, 0, 0, 0, winwidth/(width*16*scale), winheight/(height*16*scale))
					end
				end
			--end
		end
	end
	
	return pass
end

-- list of shaders that need po2-sized canvases
shaders.needspo2 = {
	["4xBR"] = true,
	["waterpaint"] = true,
	--["CRT"] = true,
}

shaders.passes = {}

-- call at the end of love.load
-- numpasses is the max number of concurrent shaders (default 2)
function shaders:init(numpasses)
	numpasses = numpasses or 2
	
	if not supported then
		return
	end
	
	local files = love.filesystem.getDirectoryItems("shaders")
	
	for i,v in ipairs(files) do
		local filename, filetype = v:match("(.+)%.(.-)$")
		if filetype == "frag" then
			local name = "shaders".."/"..v
			if love.filesystem.getInfo(name).type == "file" then
				local str = love.filesystem.read(name)
				local success, effect = pcall(love.graphics.newShader, str)
				if success then
					local defs = {}
					for vtype, extern in str:gmatch("extern (%w+) (%w+)") do
						defs[extern] = true
					end
					self.effects[filename] = {effect, str, defs, needspo2 = not not self.needspo2[filename]}
				else
					print(string.format("shader (%s) is screwed up, yo:\n", filename), effect)
				end
			end
		end
	end
	
	for i=1, numpasses do
		self.passes[i] = CreateShaderPass()
	end
	
	self:refresh()
end

-- call when setting shader for first time and when changing shaders
-- i is the index (1 or 2, unless you specify a different number of max passes on init)
-- pass nil as the second argument to disable that shader pass
-- don't call before shaders:init()
function shaders:set(i, shadername)
	if not supported then return end
	
	i = i or 1
	local pass = self.passes[i]
	if not pass then return end
	
	if shadername == nil or not self.effects[shadername] or not supported then
		pass.on = false
		pass.cureffect = nil
	else
		pass.on = true
		pass.cureffect = shadername
		pass:useCanvas(supports_npo2 and not self.effects[shadername].needspo2)
	end
end

-- for tweaking some of the 'extern' parameters in the shaders
-- returns true if it worked, false with an error message otherwise
function shaders:setParameter(shadername, paramname, ...)
	if self.effects[shadername] then
		local effect = self.effects[shadername][1]
		return pcall(effect.send, effect, paramname, ...)
	end
end

-- automatically called on init
-- should also be called when resolution changes or fullscreen is toggled
function shaders:refresh()
	if not supported then return end
	
	if not self.scale or self.scale ~= scale
	or not self.xres or not self.yres
	or self.xres ~= width*16*scale or self.yres ~= height*16*scale then
		self.scale = scale
		
		self.xres, self.yres = width*16*scale, height*16*scale
		self.po2xres, self.po2yres = FindNextPO2(self.xres), FindNextPO2(self.yres)
		
		for i,v in ipairs(self.passes) do
			self:set(i, v.cureffect)
		end
	end
	
	--collectgarbage("collect")
end

-- call in love.draw before drawing whatever you want post-processed
-- note: don't change shaders in between predraw and postdraw!
function shaders:predraw()
	if not supported then return end
	
	-- only predraw the first available pass here (we'll do the rest in postdraw)
	self.curcanvas = nil
	for i,v in ipairs(self.passes) do
		local canvas = v:predraw()
		if canvas then
			self.curcanvas = {canvas=canvas, index=i}
			break
		end
	end
end

-- call in love.draw after drawing whatever you want post-processed
function shaders:postdraw()
	if not supported or not self.curcanvas then return end
	
	local blendmode = love.graphics.getBlendMode()
	love.graphics.setBlendMode("alpha", "premultiplied")
	love.graphics.setColor(255, 255, 255)
	
	local activepasses = {}
	
	for i = self.curcanvas.index, #self.passes do
		local pass = self.passes[i]
		if pass.on and pass.canvas then
			table.insert(activepasses, pass)
		end
	end
	
	for i,v in ipairs(activepasses) do
		if i < #activepasses then
			activepasses[i+1]:predraw()
		elseif glassrootactive then
			--the liquid glass GUI draws the frame into its own canvas first (see love.draw)
			love.graphics.setCanvas({glassrootcanvas, stencil=true})
		else
			love.graphics.setCanvas()
		end
		v:postdraw(i)
	end

	love.graphics.setBlendMode(blendmode)
	love.graphics.setShader()
end

-- Draws something through the shader passes onto whatever canvas is current, keeping its transparency, so it can go
-- over a picture the shaders were already applied to (the warp fade with fadeavoidantshaders, see lovedraw).
-- drawfn draws the thing in the game's own coordinates.
-- The passes only give back opaque pictures (some of them flip or bend the picture, so the original alpha can't just
-- be put back), so the layer goes through them twice, over black and over white. The difference between the two
-- results is how see-through each pixel is, and the one over black is its colour.
local scratch = {}

local function scratchcanvas(name)
	local c = scratch[name]
	if not c or c:getWidth() ~= shaders.xres or c:getHeight() ~= shaders.yres then
		c = love.graphics.newCanvas(shaders.xres, shaders.yres)
		c:setFilter("nearest", "nearest")
		scratch[name] = c
	end
	return c
end

local mattesource = [[
extern Image whitebg;
vec4 effect(vec4 color, Image tex, vec2 uv, vec2 screen_coords)
{
	vec3 overblack = Texel(tex, uv).rgb;
	vec3 overwhite = Texel(whitebg, uv).rgb;
	float alpha = clamp(1.0 - (overwhite.r + overwhite.g + overwhite.b - overblack.r - overblack.g - overblack.b) / 3.0, 0.0, 1.0);
	return vec4(min(overblack, vec3(alpha)), alpha);
}
]]
local matteshader, mattefailed = nil, false

local function getmatteshader()
	if not matteshader and not mattefailed then
		local ok, result = pcall(love.graphics.newShader, mattesource)
		if ok then
			matteshader = result
		else
			mattefailed = true
			print("shader error: could not make the alpha shader:\n", result)
		end
	end
	return matteshader
end

-- puts source through the active passes one after the other, like postdraw does, and leaves the result on dest
local function runpasses(source, dest, active)
	love.graphics.setShader()
	love.graphics.setBlendMode("alpha", "premultiplied")
	love.graphics.setColor(255, 255, 255, 255)
	love.graphics.setCanvas(active[1].canvas.canvas)
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.draw(source, 0, 0)

	for i, pass in ipairs(active) do
		local effect = shaders.effects[pass.cureffect]
		for def in pairs(effect[3]) do
			if pass.defs[def] then
				if def == "time" then
					pass.defs[def] = love.timer.getTime()
				end
				effect[1]:send(def, pass.defs[def])
			end
		end
		if effect.supported == nil then
			effect.supported = pcall(love.graphics.setShader, effect[1])
			if not effect.supported then
				print(string.format("Error setting shader: %s!", pass.cureffect))
			end
		end

		love.graphics.setCanvas(i < #active and active[i+1].canvas.canvas or dest)
		love.graphics.clear(0, 0, 0, 0)
		if effect.supported then
			love.graphics.setShader(effect[1])
		else
			love.graphics.setShader()
		end
		love.graphics.draw(pass.canvas.canvas, pass.canvas.quad, 0, 0)
		love.graphics.setShader()
	end
end

function shaders:drawthrough(drawfn)
	local active = {}
	for i, pass in ipairs(self.passes) do
		if supported and pass.on and pass.canvas and pass.defs and self.effects[pass.cureffect] then
			table.insert(active, pass)
		end
	end

	local previous = love.graphics.getCanvas()
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()

	local layer = scratchcanvas("layer")
	love.graphics.setCanvas({layer, stencil=true})
	love.graphics.clear(0, 0, 0, 0)
	drawfn()
	love.graphics.setShader()

	local matte = #active > 0 and getmatteshader()
	local outblack, outwhite
	if matte then
		local background = scratchcanvas("background")
		outblack, outwhite = scratchcanvas("outblack"), scratchcanvas("outwhite")
		for i = 1, 2 do
			love.graphics.setCanvas(background)
			if i == 1 then
				love.graphics.clear(0, 0, 0, 255)
			else
				love.graphics.clear(255, 255, 255, 255)
			end
			love.graphics.setBlendMode("alpha", "premultiplied")
			love.graphics.setColor(255, 255, 255, 255)
			love.graphics.draw(layer, 0, 0)
			runpasses(background, i == 1 and outblack or outwhite, active)
		end
	end

	if previous then
		love.graphics.setCanvas({previous, stencil=true})
	else
		love.graphics.setCanvas()
	end
	love.graphics.setBlendMode("alpha", "premultiplied")
	love.graphics.setColor(255, 255, 255, 255)
	if matte then
		matte:send("whitebg", outwhite)
		love.graphics.setShader(matte)
		love.graphics.draw(outblack, 0, 0)
		love.graphics.setShader()
	else
		--no passes to apply (or the alpha shader didn't compile): the layer goes on as it is
		love.graphics.draw(layer, 0, 0)
	end
	love.graphics.pop()
	if previous then
		love.graphics.setCanvas({previous, stencil=true})
	else
		love.graphics.setCanvas()
	end
end