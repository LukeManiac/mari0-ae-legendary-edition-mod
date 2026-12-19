--OVERLAY TASKS
--Anything that shows a loading overlay (renderoverlay) and then does a lot of work (loading a level, the editor, a
--mappack, refreshing data...) now does that work in the background, a little every frame, instead of stopping the
--whole program until it's done:
--
--* Every input callback and love.update runs inside a coroutine. When renderoverlay is called inside one, it shows the
--  overlay and hands the rest of that callback to the main loop: the coroutine is resumed once a frame, in place of the
--  game's update, until it's finished.
--* While it runs, the game is frozen (no updates, input is ignored), but the window isn't: LÖVE keeps handling the
--  window's events and drawing frames, so it can be moved, closed and doesn't stop responding.
--* The work gives the frame back (overlayyield) at points inside the long loops (map tiles, enemies, animations,
--  tiles, previews...) once it's used up its share of the frame (OVERLAYTASK_BUDGET).
--* What's drawn meanwhile is a picture of the screen taken when the overlay first showed, never the half-loaded game,
--  with the overlay's text on top. A text ending in "..." animates its dots: "", ".", "..", "...", one every 0.5 seconds.
--
--LÖVE's own threads (love.thread) can't run this work: they have their own Lua state, so they can't see or change the
--game's tables, and they can't make images or canvases. Coroutines run on the main thread, where all of that works.

--seconds of work per frame for frozen loading overlays: at least OVERLAYTASK_BUDGET (about 30 frames a second), and
--more when frames are slow to draw, so the work always gets about OVERLAYTASK_WORKSHARE of the time (see resume). A
--frame costs the same however much work came before it, so with a fixed budget a slow frame (a big window, software
--drawing, vsync) could take as long as the work itself, and loading took up to twice as long
OVERLAYTASK_BUDGET = 1/30
OVERLAYTASK_MAXBUDGET = 0.25 --never longer than this between frames, so the window keeps handling its events
OVERLAYTASK_WORKSHARE = 0.9 --the share of the time the work gets
OVERLAYTASK_BACKGROUND_BUDGET = 1/240 --background work gets only a small slice of each frame
OVERLAYTASK_DOTTIME = 0.5 --seconds between each step of the "..." animation

overlaytask = nil --the work running in the background: {co = coroutine, done?}
overlayfrozen = nil --{text, start}: the overlay drawn over the frozen picture
overlaysnapshot = nil --the frozen picture
overlayfadesnapshot = nil --the warp fade on its own (with fadeavoidantshaders it goes over the shaded frozen picture)

local handlerco = nil --the callback coroutine running right now (nil outside of one)
local backgroundco = nil --a coroutine that yields while the game keeps running
local resumeat = 0 --when the running coroutine was last resumed
local yieldedat = nil --when the work last gave the frame back
local frametime = nil --how long a frame takes between two pieces of work (smoothed)
local budget = OVERLAYTASK_BUDGET --seconds of work before the next frame

--whether the code running now can hand the rest of its work to the main loop
function overlaytask_canyield()
	local running = coroutine.running()
	return (handlerco ~= nil and running == handlerco) or (backgroundco ~= nil and running == backgroundco)
end

--resumes background work that should yield without freezing the game's updates or drawing
function overlaytask_resumebackground(co)
	local previousco = backgroundco
	local previousresumeat = resumeat
	backgroundco = co
	resumeat = love.timer.getTime()
	local ok, err = coroutine.resume(co)
	backgroundco = previousco
	resumeat = previousresumeat
	if not ok then
		error(debug.traceback(co, tostring(err)), 0)
	end
	return coroutine.status(co) ~= "dead"
end

--whether background work is running (the game is frozen)
function overlaytask_busy()
	return overlaytask ~= nil or (overlayfrozen ~= nil and overlaytask_canyield())
end

--gives the frame back to the main loop if the background work has used up its share of it (or always, with force).
--Does nothing outside of background work, so long loops can call it whenever
function overlayyield(force)
	if not overlaytask_canyield() then
		return
	end
	if not force and not overlayfrozen and coroutine.running() ~= backgroundco then
		return --no overlay shown: the work isn't in the background, so it runs straight through like before
	end
	local workbudget = budget
	if backgroundco and coroutine.running() == backgroundco then
		workbudget = OVERLAYTASK_BACKGROUND_BUDGET
	end
	if force or love.timer.getTime() - resumeat >= workbudget then
		yieldedat = overlayfrozen and love.timer.getTime() or nil
		coroutine.yield()
		resumeat = love.timer.getTime()
	end
end

--a text ending in "..." with its dots animated: "", ".", "..", "..." (start: when the animation began). Only the dots
--that are showing are in the text, so it's centred as it is
function overlay_animatedtext(text, start)
	text = tostring(text)
	local base
	if text:sub(-3) == "..." then
		base = text:sub(1, -4)
	elseif text:sub(-3) == "…" then
		base = text:sub(1, -4) --one character, three bytes
	else
		return text
	end
	local n = math.floor((love.timer.getTime() - start)/OVERLAYTASK_DOTTIME) % 4
	return base .. string.rep(".", n)
end

--the overlay drawn from love.draw (donotpresentgraphics): its dots start over whenever the text changes, or when it
--hasn't been drawn for a moment
local drawnoverlay = {text = nil, start = 0, last = 0}
function overlay_drawnanimatedtext(text)
	local now = love.timer.getTime()
	if drawnoverlay.text ~= text or now - drawnoverlay.last > 0.25 then
		drawnoverlay.text = text
		drawnoverlay.start = now
	end
	drawnoverlay.last = now
	return overlay_animatedtext(text, drawnoverlay.start)
end

--takes the picture that's shown while the work runs: the frame as it is now, without the status overlays, the
--dimming or the text (overlaytask_draw puts the status overlays, the dimming and the text over it)
function overlaytask_snapshot(donotupdate)
	overlaysnapshot = nil
	overlayfadesnapshot = nil
	overlaycapturepending = true
	overlaycapturestarted = false

	--Wait for the normal love.draw callback to render and capture the finished frame.
	while not overlaysnapshot do
		coroutine.yield()
	end

	overlaycapturepending = false
	overlaycapturestarted = false
end

--Called at the start of love.draw while a snapshot is wanted. Draws the game once more into a canvas of its own, with
--the shader passes off and without the status overlays. The letterboxing and the shaders aren't in the picture: the
--frozen frame goes through them like the live game does, so they're applied once
local overlaysnapcanvas = nil

function overlaytask_capture(donotupdate)
	overlaycapturestarted = true

	local target
	if (resizable or android) and canvas then
		target = canvas
	else
		local ww, wh = love.graphics.getDimensions()
		if not overlaysnapcanvas or overlaysnapcanvas:getWidth() ~= ww or overlaysnapcanvas:getHeight() ~= wh then
			overlaysnapcanvas = love.graphics.newCanvas(ww, wh)
			overlaysnapcanvas:setFilter("nearest", "nearest")
		end
		target = overlaysnapcanvas
	end

	local passeson = {}
	for i, pass in ipairs(shaders.passes) do
		passeson[i] = pass.on
		pass.on = false
	end

	love.graphics.setCanvas({target, stencil=true})
	love.graphics.clear(love.graphics.getBackgroundColor())
	local ok, err = pcall(lovedraw, donotupdate, true)
	love.graphics.setCanvas()

	for i, pass in ipairs(shaders.passes) do
		pass.on = passeson[i]
	end
	if not ok then
		error(err, 0)
	end

	local snapshotdata = target:newImageData()

	--with fadeavoidantshaders lovedraw leaves the warp fade out of the picture (it would get the shaders): it's taken
	--on its own here, so the frozen frame can put it over the shaded picture (overlaytask_drawfade)
	overlayfadesnapshot = nil
	if FadeAvoidantShaders and warptransition_active() then
		love.graphics.setCanvas({target, stencil=true})
		love.graphics.clear(0, 0, 0, 0)
		local okfade, errfade = pcall(warptransition_draw)
		love.graphics.setCanvas()
		if not okfade then
			error(errfade, 0)
		end
		overlayfadesnapshot = love.graphics.newImage(target:newImageData())
	end

	overlaysnapshot = love.graphics.newImage(snapshotdata)
end

--drawn by lovedraw over the frozen picture once the shaders are on it (with fadeavoidantshaders): the warp fade
function overlaytask_drawfade()
	if not overlayfrozen or not overlayfadesnapshot then
		return
	end
	local ww, wh = getproperwindowsize()
	local sw, sh = overlayfadesnapshot:getDimensions()
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setColor(255, 255, 255, 255)
	love.graphics.draw(overlayfadesnapshot, 0, 0, 0, ww/sw, wh/sh)
	love.graphics.pop()
end

--drawn by lovedraw in place of the game while the work runs: just the frozen picture. Returns true if it drew
--It's drawn between shaders:predraw and shaders:postdraw like the game is, so the letterboxing and the shaders come
--from the normal drawing and the picture (taken without them, see overlaytask_capture) gets them once. The overlay
--itself (status overlays, dimming, text) isn't in here: it goes on top afterwards, without the shaders
function overlaytask_draw()
	if not overlayfrozen then
		return false
	end
	local ww, wh = getproperwindowsize()
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	if overlaysnapshot then
		local sw, sh = overlaysnapshot:getDimensions()
		love.graphics.setColor(255, 255, 255)
		love.graphics.draw(overlaysnapshot, 0, 0, 0, ww/sw, wh/sh)
	else
		love.graphics.setColor(0, 0, 0, 255)
		love.graphics.rectangle("fill", 0, 0, ww, wh)
	end
	love.graphics.pop()
	return true
end

--drawn at the very end of love.draw while the work runs, over the finished (shaded, letterboxed) frame: the status
--overlays, the dimming and the text, with no shader on them. They're game drawing, so they're drawn on the game's canvas
--and put on the window the way love.draw puts the game on it
--drawunder (optional) is run before the dimming and the text, so what it draws (the status overlays) is under them
function overlaytask_drawoverlay(drawunder)
	if not overlayfrozen then
		return
	end
	local gamecanvas = nil
	local cw, ch = getproperwindowsize()
	if (resizable or android) and canvas then
		gamecanvas = canvas
		love.graphics.setCanvas({gamecanvas, stencil=true})
		love.graphics.clear(0, 0, 0, 0)
	end
	if drawunder then
		drawunder()
	end
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setColor(0, 0, 0, 127)
	love.graphics.rectangle("fill", 0, 0, cw, ch)
	love.graphics.setColor(255, 255, 255, 255)
	centerprintscreen(overlay_animatedtext(overlayfrozen.text, overlayfrozen.start))
	love.graphics.pop()
	if gamecanvas then
		love.graphics.setCanvas()
		love.graphics.push("all")
		love.graphics.origin()
		love.graphics.setScissor()
		love.graphics.setShader()
		love.graphics.setBlendMode("alpha", "premultiplied")
		love.graphics.setColor(255, 255, 255, 255)
		local tw, th = winwidth, winheight
		if letterboxfullscreen then
			local s = math.min(tw/cw, th/ch)
			love.graphics.draw(gamecanvas, tw/2, th/2, 0, s, s, cw/2, ch/2)
		else
			love.graphics.draw(gamecanvas, 0, 0, 0, tw/cw, th/ch)
		end
		love.graphics.pop()
	end
end

--vsync is turned off while the work runs: with it on, every frame waits for the monitor, and a frame whose work runs
--past a refresh waits for a whole extra one, so the work only got about half of the time
local savedvsync = nil

local function vsyncoff()
	if savedvsync == nil and love.window and love.window.getVSync then
		savedvsync = love.window.getVSync()
		if savedvsync ~= 0 then
			love.window.setVSync(0)
		end
	end
end

local function vsyncrestore()
	if savedvsync ~= nil then
		if savedvsync ~= 0 then
			love.window.setVSync(savedvsync)
		end
		savedvsync = nil
	end
end

local function finish()
	yieldedat, frametime, budget = nil, nil, OVERLAYTASK_BUDGET
	overlaytask = nil
	overlayfrozen = nil
	overlaysnapshot = nil
	overlayfadesnapshot = nil
	vsyncrestore()
end

local function check(co, ok, err)
	if not ok then
		finish()
		error(debug.traceback(co, tostring(err)), 0)
	end
	if coroutine.status(co) == "dead" then
		finish()
		return false
	end
	return true
end

--runs one more piece of the background work (the main loop calls this in place of love.update)
local function resume()
	local task = overlaytask
	local co = task.co
	if overlayfrozen then
		vsyncoff() --the fade before it still waits for the monitor, so it stays smooth
	end
	--how long the frame in between took, and from that how much work to do before the next one
	local now = love.timer.getTime()
	if yieldedat then
		local gap = now - yieldedat
		frametime = frametime and (frametime*0.7 + gap*0.3) or gap
		budget = math.max(OVERLAYTASK_BUDGET, math.min(OVERLAYTASK_MAXBUDGET, frametime*OVERLAYTASK_WORKSHARE/(1 - OVERLAYTASK_WORKSHARE)))
		yieldedat = nil
	end
	handlerco = co
	resumeat = now
	local ok, err = coroutine.resume(co)
	handlerco = nil
	check(co, ok, err)
end

--KEYS PRESSED WHILE LOADING
--keys pressed while the work runs aren't lost: each press is added to the end of overlaykeyqueue. Once the work is
--done, the nth key of the queue is pressed on the nth frame after the end (the 1st on the 1st frame, the 2nd on the
--2nd...), so a key pressed 5 times is pressed 5 times. A pressed key is let go of on the frame after its press, unless
--it's still held down for real. Until then, love.keyboard.isDown says it's down.
--If a pressed key starts more work, the rest wait for it and count their frames again from its end, and keys pressed
--during it go on the end
overlaykeyqueue = {} --{key, scancode} for every key pressed while the work ran, oldest first
local virtualdown = {} --keys pressed by the playback and not let go of yet: key = scancode
local releasing = nil --the key pressed on the last frame, let go of on this one: {key, scancode}

local function normalkey(k)
	if k == " " then
		return "space"
	end
	return k
end

local function overlaykeys_queue(key, scancode, isrepeat)
	if isrepeat then
		return --a held key's repeats aren't new presses
	end
	table.insert(overlaykeyqueue, {key = key, scancode = scancode})
end

--runs once a frame while the game isn't frozen: lets go of the last frame's key, then presses the next one
function overlaykeys_play()
	if releasing then
		local entry = releasing
		releasing = nil
		local key = normalkey(entry.key)
		if virtualdown[key] and not (entry.scancode and love.keyboard.isScancodeDown(entry.scancode)) then
			virtualdown[key] = nil
			love.keyreleased(entry.key, entry.scancode)
			if overlaytask then
				return --letting go of it started more work
			end
		end
		virtualdown[key] = nil
	end
	local entry = table.remove(overlaykeyqueue, 1)
	if not entry then
		return
	end
	virtualdown[normalkey(entry.key)] = entry.scancode or true
	releasing = entry
	love.keypressed(entry.key, entry.scancode, false)
end

--Alt+F4 closes the game straight away, loading or not, and is never queued
local function isaltf4(key)
	return key == "f4" and (love.keyboard.isScancodeDown("lalt") or love.keyboard.isScancodeDown("ralt"))
end

--callbacks that keep working while the game is frozen: the window's own events
local PASSTHROUGH = {quit = true, resize = true, visible = true}

local function wrap(name)
	local f = love[name]
	if type(f) ~= "function" then
		return
	end
	love[name] = function(...)
		if PASSTHROUGH[name] then
			return f(...) --never in the background: quit has to finish before the window closes
		end
		if name == "keypressed" and isaltf4(...) then
			love.event.quit()
			return
		end
		if overlaytask then
			if name == "update" then
				resume()
			elseif name == "keypressed" then
				overlaykeys_queue(...)
			end
			return --frozen: other input is ignored
		end
		if name == "keyreleased" and not handlerco then
			virtualdown[normalkey((...))] = nil --let go of for real
		end
		if name == "update" and not handlerco then
			overlaykeys_play()
			if overlaytask then
				return --a played-back key started more work
			end
		end
		if handlerco then
			return f(...) --called from inside another callback (android buttons, the mouse wheel...): part of that one
		end
		local co = coroutine.create(f)
		handlerco = co
		resumeat = love.timer.getTime()
		local results = {coroutine.resume(co, ...)}
		handlerco = nil
		if check(co, results[1], results[2]) then
			--renderoverlay handed the rest of this callback to the main loop
			overlaytask = {co = co}
			return
		end
		return unpack(results, 2)
	end
end

local CALLBACKS = {
	"update", "keypressed", "keyreleased", "textinput", "mousepressed", "mousereleased", "mousemoved", "wheelmoved",
	"filedropped", "directorydropped", "focus", "joystickpressed", "joystickreleased", "joystickaxis", "joystickhat",
	"gamepadpressed", "gamepadreleased", "gamepadaxis", "joystickadded", "joystickremoved",
	"touchpressed", "touchreleased", "touchmoved", "resize", "visible", "quit",
}

--wraps love's callbacks (once love.load has set them all up)
function overlaytask_install()
	if overlaytask_installed then
		return
	end
	overlaytask_installed = true
	for _, name in ipairs(CALLBACKS) do
		wrap(name)
	end
	--a key held by the playback counts as down
	local isdown = love.keyboard.isDown
	love.keyboard.isDown = function(...)
		if isdown(...) then
			return true
		end
		for i = 1, select("#", ...) do
			if virtualdown[normalkey((select(i, ...)))] then
				return true
			end
		end
		return false
	end
end