touchButton = class:new()

--Liquid glass (see guiglass.lua): without a skin image, every touch button is a glass panel, the same as the GUI's
--buttons. Round buttons are circles, the rest have the GUI's corners (0.3 of the shorter side). Holding one squashes
--it wide and leans it towards the finger, and letting go wobbles it back with a jelly. A button that's on (run lock,
--the editor's toggles, the player being controlled) is a white pane with black text, its rim lit, grown a little like
--a button selected with the keys. Portal buttons are tinted with the portal's colour. Every change of look eases with
--ease_in_out_quad over TOUCHGLASS_TIME, the same as the GUI's, and buttons fade in and out as they come and go.
TOUCHGLASS_TIME = 0.25       --how long the held, on and shown looks take to change
TOUCHGLASS_SHOWSCALE = 0.85  --how big a button is when it starts fading in (and ends fading out)
TOUCHGLASS_HOVERSCALE = 1.03 --how much a button grows while it's held or on
TOUCHGLASS_ONTINT = 0.85     --how much white an on button's pane has
TOUCHGLASS_PORTALTINT = 0.75 --how much of the portal's colour a portal button's pane has
TOUCHGLASS_ARROWSIZE = 0.28  --the d-pad's arrows: the distance from their middle to their tip, by the button's shorter side

function touchButton:init(i,t,x,y,w,h,round)
	--Function
	self.player = 1
	self.i = i or "run"
	if self.i == "l" or self.i == "r" then
		self.mousebut = true
	elseif type(self.i) == "string" then
		self.key = true
	else
		self.func = true
	end

	self.held = false
	self.ti = false
	self.touch = false

	self.autoscrollGone = false

	--Appearance
	self.x = x
	self.y = y
	self.w = w
	self.h = h
	self.round = round
	if self.round then
		self.r = self.w/2
	end
	self.text = t
	if type(t) == "table" then
		self.text = false
		self.img = t[1]
		self.q = t[2]
	end
	--self.arrow: "left", "right", "up" or "down" draws the d-pad's arrow (glass only, the skin has its own)

	--Active conditions
	self.active = true
	self.editor = false
	self.portal = false
	self.alwaysactive = false
end

--Eases one of the glass looks (key: "heldmix", "onmix" or "showmix") towards on (true or false), restarting from where
--it got to when on changes partway. Its first look starts it where it should be
function touchButton:glassmix(key, on)
	local target = 0
	if on then
		target = 1
	end
	local now = love.timer.getTime()
	local mix = self[key]
	if not mix then
		mix = {from = target, to = target, start = now - TOUCHGLASS_TIME}
		self[key] = mix
	end
	local p = ease_in_out_quad((now - mix.start)/TOUCHGLASS_TIME)
	local value = lerp(mix.from, mix.to, p)
	if target ~= mix.to then
		mix.from, mix.to, mix.start = value, target, now
	end
	return value
end

--the finger on the button in its own coordinates (game pixels), for guiglass's lean
function touchButton:mousepos()
	if self.touchx then
		return self.touchx, self.touchy
	end
	return self.x+self.w/2, self.y+self.h/2
end

function touchButton:draw(spriteBatch, quad)
	--Skin
	if spriteBatch then
		if not self.active then
			return
		end
		local highlight = (self.highlightFunc and self.highlightFunc())
		local x, y, w, h = quad[1]:getViewport()
		if self.held then
			spriteBatch:add(quad[2], self.x, self.y, 0, self.w/w, self.h/h)
		else
			spriteBatch:add(quad[1], self.x, self.y, 0, self.w/w, self.h/h)
		end

		if highlight then
			spriteBatch:add(quad[3], self.x, self.y, 0, self.w/w, self.h/h)
		end
		return
	end

	--No skin: liquid glass
	self:drawglass()
end

function touchButton:drawglass()
	local highlight = self.highlightFunc and self.highlightFunc()
	local shown = self:glassmix("showmix", self.active)
	local on = self:glassmix("onmix", highlight)
	local held = self:glassmix("heldmix", self.held)
	if shown <= 0.004 then
		return
	end

	local x, y, w, h = self.x, self.y, self.w, self.h
	local cx, cy = x+w/2, y+h/2
	local r
	if self.round then
		r = math.min(w, h)/2
	else
		r = math.min(w, h)*0.3
	end
	local lit = math.max(on, held)

	love.graphics.push()
	--coming and going: it grows in from a little smaller as it fades in, and shrinks as it fades out
	--(motion_scale only fades with reduce motion)
	local grow = lerp(TOUCHGLASS_SHOWSCALE, 1, shown)
	love.graphics.translate(cx, cy)
	motion_scale(grow, grow)
	love.graphics.translate(-cx, -cy)

	--held: squash and lean towards the finger, held until it lets go (not the mouse), then the jelly.
	--on: grow, without the lean
	guiglass.push(self, cx, cy, w, h, self.held, {
		hoverscale = TOUCHGLASS_HOVERSCALE,
		forcescale = highlight,
		held = self.held,
	})

	--the pane: dark glass, the portal's colour, or white while it's on
	local base = {0, 0, 0}
	local basestrength = guiglass.tintstrength
	if self.portal and self.color then
		base = self.color
		basestrength = TOUCHGLASS_PORTALTINT
	end
	local tint = {lerp(base[1], 255, on), lerp(base[2], 255, on), lerp(base[3], 255, on)}
	local grey = lerp(127, 255, lit)
	guiglass.panel(x, y, w, h, r, {
		tint = tint,
		tintstrength = lerp(basestrength, TOUCHGLASS_ONTINT, on),
		rim = {grey, grey, grey},
		rimstrength = lerp(0.45, 0.95, lit),
		alpha = shown,
	})

	--what's on it: white, black while it's on
	local ink = lerp(255, 0, on)
	love.graphics.setColor(ink, ink, ink, 255*shown)
	if self.arrow then
		self:drawarrow(cx, cy, math.min(w, h)*TOUCHGLASS_ARROWSIZE)
	elseif self.text then
		properprintfast(self.text, math.floor(cx-string.len(self.text)*4), math.floor(cy-4))
	elseif self.img then
		love.graphics.draw(self.img, self.q, x, y)
	end

	guiglass.pop()
	love.graphics.pop()
	love.graphics.setColor(255, 255, 255, 255)
end

local ARROWANGLES = {right = 0, down = math.pi/2, left = math.pi, up = -math.pi/2}

--the d-pad's arrow, a triangle pointing its way with its middle on x, y and its tip size away
function touchButton:drawarrow(x, y, size)
	love.graphics.push()
	love.graphics.translate(x, y)
	love.graphics.rotate(ARROWANGLES[self.arrow] or 0)
	love.graphics.polygon("fill", size, 0, -size*0.6, -size, -size*0.6, size)
	love.graphics.pop()
end

function touchButton:postDraw()
	if self.active then
		--Skin
		if self.text and self.drawText then
			properprintfast(self.text, math.floor(self.x+self.w/2-string.len(self.text)*4), math.floor(self.y+self.h/2-4))
		elseif self.img then
			love.graphics.draw(self.img,self.q,self.x,self.y)
		end
	end
end

function touchButton:update(dt)
	--Check if it should be active
	if self.hide or jsonerrorwindow.opened then
		self.active = false
	elseif self.editor then
		self.active = editormode and (not editormenuopen) and ((not HIDEANDROIDBUTTONS) or self.hideButton) and ((not self.editorTool) or ANDROIDSHOWTOOLS)
	elseif self.portal then
		if objects and objects["player"] and objects["player"][self.player].portalgun then
			self.active = ((not editormode) or (((not editormenuopen) and editorstate == "portalgun") and (not HIDEANDROIDBUTTONS)))
		else
			self.active = false
		end
	elseif self.i == "runlock" then
		self.active = (gamestate == "game") and ((not editormode) or (not editormenuopen) and (autoscroll and (not HIDEANDROIDBUTTONS)))
	else
		self.active = ((not editormode) or ((not editormenuopen) and (not (self.autoscrollGone and (not autoscroll))) and (not HIDEANDROIDBUTTONS)) or self.i == "start")
			and (not (self.gameOnly and gamestate ~= "game"))
			and (not (self.multiplayerOnly and (players <= 1 or (SERVER or CLIENT) or players < self.playeri)))
			and (gamestate ~= "filebrowser")
	end
end

function touchButton:over(x,y)
	if x > self.x and x < self.x+self.w and y > self.y and y < self.y+self.h then
		return true
	end
	return false
end

function touchButton:testPress(id,x,y)
	if self.active and self:over(x,y) then
		return self:press(id,x,y)
	end
end
function touchButton:testRelease(id,x,y)
	if self.active and self.id == id then
		return self:release(id,x,y)
	end
end

--the finger holding it moved (game pixels), so it leans after it
function touchButton:moved(x,y)
	self.touchx, self.touchy = x, y
end

function touchButton:press(id,x,y)
	if (not self.held) then
		self.held = true
		self.id = id
		self.touchx, self.touchy = x, y
		guiglass.press(self)

		if self.key then
			if self.i == "start" then
				if gamestate == "game" or gamestate == "options" or gamestate == "mappackmenu" or gamestate == "onlinemenu" then
					love.keypressed("escape")
				else
					love.keypressed("return")
				end
			elseif self.i == "runlock" then
				if gamestate == "game" then
					touchRunLock = not touchRunLock
				end
			elseif controls[self.player][self.i][1] then
				if controls[self.player][self.i][1] == "joy" then
					local c = controls[self.player][self.i]
					if c[3] == "but" then
						love.joystickpressed(c[2],c[4],"simulated")
					end
				else
					love.keypressed(controls[self.player][self.i][1])
				end
			end
		end
		if self.mousebut then
			local x,y = androidGetCoords(mouseTouchX,mouseTouchY)
			love.mousepressed(mouseTouchX,mouseTouchY,self.i,"simulated")
		end
		if self.func then
			self.i()
		end
		return true
	end
	return false
end

function touchButton:release(id,x,y)
	if self.held then
		self.held = false
		self.id = false
		guiglass.release(self)

		if self.key then
			if self.i == "start" then
				if gamestate == "game" or gamestate == "options" or gamestate == "mappackmenu" or gamestate == "onlinemenu" then
					love.keyreleased("escape")
				else
					love.keyreleased("return")
				end
			elseif self.i == "runlock" then
			elseif controls[self.player][self.i][1] then
				if controls[self.player][self.i][1] == "joy" then
					local c = controls[self.player][self.i]
					if c[3] == "but" then
						love.joystickreleased(c[2],c[4],"simulated")
					end
				else
					love.keyreleased(controls[self.player][self.i][1])
				end
			end
		end
		if self.mousebut then
			local x,y = androidGetCoords(mouseTouchX,mouseTouchY)
			love.mousereleased(mouseTouchX,mouseTouchY,self.i,"simulated")
		end
	end
end