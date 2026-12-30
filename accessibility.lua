--ACCESSIBILITY
--The settings of the options menu's accessibility tab and the pause menu's accessibility page, what each one does,
--and the categorised layout both menus share:
--
--	Category:
--	    <label>        <widget>
--
--Loaded at the top of main.lua (before the config is read), so everything here only defines things: it doesn't use
--the window, the language or other modules until they are called.

------------------------------------------------------------
-- settings
------------------------------------------------------------

--every setting: its widget, its label (a TEXT key) and its range or entries (what's saved, and the TEXT keys shown for them)
local ITEMS = {
	reducemotion = {kind = "checkbox", label = "reduce motion"},
	shakeintensity = {kind = "slider", label = "screen shake", min = 25, max = 100, step = 5},
	shakedirection = {kind = "dropdown", label = "shake direction", entries = {"vertical", "horizontal", "both"},
		display = {"shake vertical", "shake horizontal", "shake both"}},
	camerasmoothing = {kind = "checkbox", label = "smooth camera"},
	reducetransparency = {kind = "checkbox", label = "reduce transparency"},
	increasecontrast = {kind = "checkbox", label = "increase contrast"},
	colourfilter = {kind = "dropdown", label = "colour filter", entries = {"none", "protanopia", "deuteranopia", "tritanopia"},
		display = {"filter none", "protanopia", "deuteranopia", "tritanopia"}},
	hudoutline = {kind = "checkbox", label = "a11y hud outline"},
	shadersdontaffecttransitions = {kind = "checkbox", label = "shaders don't affect transitions"},
	cursorsize = {kind = "dropdown", label = "text cursor", entries = {"normal", "large", "extra large"},
		display = {"cursor normal", "cursor large", "cursor extra large"}},
	gamespeed = {kind = "slider", label = "game speed", min = 25, max = 100, step = 5},
	halfopaqueblink = {kind = "checkbox", label = "half-opaque blink"},
	clicknotices = {kind = "checkbox", label = "click to dismiss"},
	reduceflashing = {kind = "checkbox", label = "reduce flashing"},
	playerindicator = {kind = "checkbox", label = "player indicator"},
	aimline = {kind = "checkbox", label = "aim line"},
	lowtimewarning = {kind = "checkbox", label = "low time warning"},
	jumpbuffer = {kind = "checkbox", label = "jump buffer"},
	coyotetime = {kind = "checkbox", label = "coyote time"},
	pitrescue = {kind = "checkbox", label = "pit rescue"},
	respawnwheredied = {kind = "checkbox", label = "respawn where you died"},
	generousstomps = {kind = "checkbox", label = "generous stomps"},
	infinitelives = {kind = "checkbox", label = "infinite lives"},
	infinitetime = {kind = "checkbox", label = "infinite time"},
	skipdeaths = {kind = "number", label = "skip course after", suffix = "deaths", min = 5, max = 100, step = 1},
	skipnever = {kind = "checkbox", label = "never skip automatically"},
	togglerun = {kind = "checkbox", label = "toggle run"},
	holdtoswim = {kind = "checkbox", label = "hold to swim"},
	holdtofire = {kind = "checkbox", label = "hold to fire"},
	rapidhold = {kind = "checkbox", label = "rapid hold execution"},
	--nitpicks as settings (they start as their nitpicks, see FROMNITPICKS)
	backwardsmoothing = {kind = "checkbox", label = "backward smoothing"},
	completelycenteredcamera = {kind = "checkbox", label = "completely centered camera"},
	modernmultiplayercamera = {kind = "checkbox", label = "modern multiplayer camera"},
	splitscreenmultiplayer = {kind = "checkbox", label = "splitscreen multiplayer"},
	horizontalsplitscreenviewports = {kind = "checkbox", label = "horizontal splitscreen viewports"},
	smwwaterphysics = {kind = "checkbox", label = "smw water physics"},
	consistentvinespeed = {kind = "checkbox", label = "consistent vine speed"},
	modernsizechangeanimation = {kind = "checkbox", label = "modern size change animation"},
	dontfreezeonsizechange = {kind = "checkbox", label = "smbx2-styled size change animation"},
	noairspeedcap = {kind = "checkbox", label = "no air speed cap"},
	inertiaphysics = {kind = "checkbox", label = "inertia physics"},
	easypausebufferinputs = {kind = "checkbox", label = "easy pause buffer inputs"},
}

--settings that can't be changed while another one makes them do nothing: greyed out, and they don't take clicks or keys
local DISABLEDWHEN = {
	skipdeaths = function() return accessibility.skipnever end, --only the automatic skip uses the number
	rapidhold = function() return not accessibility.holdtofire end, --only hold to fire repeats
	backwardsmoothing = function() return not accessibility.camerasmoothing end, --it leads by what smoothing trails
	horizontalsplitscreenviewports = function() return not accessibility.splitscreenmultiplayer end, --only splitscreen has viewports
}

local function isdisabled(key)
	local test = DISABLEDWHEN[key]
	if test and test() then
		return true
	end
	return false
end

--the categories, in order (label is a TEXT key)
local CATEGORIES = {
	{label = "motion:", items = {"reducemotion", "shakeintensity", "shakedirection", "camerasmoothing", "backwardsmoothing"}},
	{label = "display:", items = {"reducetransparency", "increasecontrast", "colourfilter", "hudoutline", "cursorsize",
		"shadersdontaffecttransitions", "reduceflashing", "playerindicator", "aimline", "lowtimewarning"}},
	{label = "gameplay:", items = {"gamespeed", "halfopaqueblink"}},
	{label = "a11ycat physics", items = {"smwwaterphysics", "consistentvinespeed", "modernsizechangeanimation",
		"dontfreezeonsizechange", "noairspeedcap", "inertiaphysics"}},
	{label = "assists:", items = {"jumpbuffer", "coyotetime", "pitrescue", "respawnwheredied", "generousstomps",
		"infinitelives", "infinitetime", "skipdeaths", "skipnever"}},
	{label = "a11ycat camera", items = {"completelycenteredcamera", "modernmultiplayercamera", "splitscreenmultiplayer",
		"horizontalsplitscreenviewports"}},
	{label = "a11ycat controls", items = {"togglerun", "holdtoswim", "holdtofire", "rapidhold",
		"easypausebufferinputs"}},
	{label = "notices:", items = {"clicknotices"}},
}

local DEFAULTS = {
	reducemotion = false,
	shakeintensity = 100, --percent, 25 to 100 in steps of 5
	shakedirection = "both",
	camerasmoothing = nil, --nil until the nitpicks are read: it starts as the camerasmoothing nitpick
	reducetransparency = false,
	increasecontrast = false,
	colourfilter = "none",
	hudoutline = false,
	shadersdontaffecttransitions = nil, --nil until the nitpicks are read: it starts as the fadeavoidantshaders nitpick
	cursorsize = "normal",
	gamespeed = 100, --percent, 25 to 100 in steps of 5
	halfopaqueblink = false,
	clicknotices = false,
	reduceflashing = false,
	playerindicator = false,
	aimline = false,
	lowtimewarning = false,
	jumpbuffer = false,
	coyotetime = false,
	pitrescue = false,
	respawnwheredied = false,
	generousstomps = false,
	infinitelives = nil, --nil until the nitpicks are read: it starts as the alwaysinfinitelives nitpick
	infinitetime = nil, --nil until the nitpicks are read: it starts as the alwaysinfinitetime nitpick
	skipdeaths = 10, --skip course after this many deaths (5 to 100)
	skipnever = true, --true: the pause menu offers to skip; false: the course is skipped by itself
	togglerun = false,
	holdtoswim = false,
	holdtofire = false,
	rapidhold = false, --with hold to fire: a throw every frame instead of every HOLD_REPEAT
}

accessibility = {}

--the settings that start as a nitpick, and the global the game reads them from. They're nil until the nitpicks
--are read (unless options.txt has them), then they start as their nitpick
local FROMNITPICKS = {
	camerasmoothing = "CameraSmoothing",
	infinitelives = "AlwaysInfiniteLives",
	infinitetime = "AlwaysInfiniteTime",
	backwardsmoothing = "BackwardSmoothing",
	completelycenteredcamera = "CompletelyCenteredCamera",
	modernmultiplayercamera = "ModernMultiplayerCamera",
	splitscreenmultiplayer = "SPLITSCREENISBACK",
	horizontalsplitscreenviewports = "HorizontalSplitScreen",
	shadersdontaffecttransitions = "FadeAvoidantShaders",
	smwwaterphysics = "SMWSwimming",
	consistentvinespeed = "ConsistentVineSpeed",
	modernsizechangeanimation = "ModernSizeChangeAnimation",
	dontfreezeonsizechange = "DontFreezeOnSizeChange",
	noairspeedcap = "NoAirSpeedCap",
	inertiaphysics = "InertiaPhysics",
	easypausebufferinputs = "EasyPauseBufferInputs",
}

local nitpicksread = false

--puts every setting back to its default (defaultconfig and reset all settings)
function accessibility_defaults()
	for key, value in pairs(DEFAULTS) do
		accessibility[key] = value
	end
	for key in pairs(FROMNITPICKS) do
		accessibility[key] = nil --(they start as their nitpicks again)
	end
	accessibility_resolve()
end

local nitpickvalues = {}

--puts a setting that comes from a nitpick where the game reads it
local function applynitpicksetting(key)
	local value = accessibility[key]
	if value == nil then
		return
	end
	if key == "splitscreenmultiplayer" and rrr_setsavedsplit and rrr_setsavedsplit(value) then
		return --(Rival Rumble Royale keeps split screen on until the battle ends)
	end
	_G[FROMNITPICKS[key]] = value
	if key == "infinitelives" then
		infinitelives = value --(the cheat tab's switch, for this session)
	elseif key == "infinitetime" then
		infinitetime = value
	end
end

--settings that start from something else once it's known
function accessibility_resolve()
	for key in pairs(FROMNITPICKS) do
		if accessibility[key] == nil and nitpicksread then
			if nitpickvalues[key] then
				accessibility[key] = true
			else
				accessibility[key] = false
			end
		end
		applynitpicksetting(key)
	end
end

--after loadnitpicks: these settings start as their nitpicks, unless options.txt already has them
function accessibility_afternitpicks()
	for key, global in pairs(FROMNITPICKS) do
		nitpickvalues[key] = _G[global]
	end
	nitpicksread = true
	accessibility_resolve()
end

--the nitpick each of those settings starts as, where it isn't the setting's own name
local NITPICKNAMES = {
	infinitelives = "alwaysinfinitelives",
	infinitetime = "alwaysinfinitetime",
	shadersdontaffecttransitions = "fadeavoidantshaders",
}

--after a mappack's nitpicks.json was loaded (or the global one put back, with loc nil): a nitpick the mappack has
--replaces its setting while the mappack is open. Every other one goes back to the setting. The settings themselves,
--and the global values Reset All Settings starts them from, aren't changed.
function accessibility_afterlocalnitpicks(loc)
	for key, global in pairs(FROMNITPICKS) do
		local name = NITPICKNAMES[key] or key
		if loc and loc[name] ~= nil then
			local value = false
			if loc[name] then
				value = true
			end
			_G[global] = value
			if key == "infinitelives" then
				infinitelives = value
			elseif key == "infinitetime" then
				infinitetime = value
			end
		else
			applynitpicksetting(key)
		end
	end
end

local function snap(item, value)
	value = tonumber(value) or item.max
	value = math.floor((value - item.min)/item.step + 0.5)*item.step + item.min
	return math.max(item.min, math.min(item.max, value))
end

local function validentry(item, value)
	for _, entry in ipairs(item.entries) do
		if entry == value then
			return true
		end
	end
	return false
end

--options.txt: every setting as a11y_<name>:<value>;
function accessibility_saveconfig()
	local s = ""
	for key, item in pairs(ITEMS) do
		local value = accessibility[key]
		if value ~= nil then
			s = s .. "a11y_" .. key .. ":" .. tostring(value) .. ";"
		end
	end
	return s
end

--one a11y_ entry of options.txt; returns true when it was one
function accessibility_loadconfigvalue(name, value)
	if type(name) ~= "string" or name:sub(1, 5) ~= "a11y_" then
		return false
	end
	local key = name:sub(6)
	local item = ITEMS[key]
	if not item or value == nil then
		return true
	end
	if item.kind == "checkbox" then
		accessibility[key] = (value == "true")
	elseif item.kind == "slider" or item.kind == "number" then
		accessibility[key] = snap(item, value)
	elseif item.kind == "dropdown" and validentry(item, value) then
		accessibility[key] = value
	end
	accessibility_resolve()
	return true
end

--the camera settings: no split screen, split screen (viewports side by side), split screen (horizontal viewports, one
--above the other)
local CAMERALAYOUTKEYS = {splitscreenmultiplayer = true, horizontalsplitscreenviewports = true}

--puts the cameras into the layout the settings pick, straight away. The pause menu doesn't update the game, so without
--this a change would only show once the game runs again. It goes for all three layouts, whichever of them was on before:
--the viewports are laid out again with their cameras on their players, and when split screen has just gone off the
--shared camera goes back to the players and the tiles are built for it
function accessibility_refreshcameras()
	if gamestate ~= "game" or not (objects and objects["player"] and objects["player"][1]) then
		return
	end
	local wassplit = splitscreenwasactive
	splitscreen_reset() --(forgets the viewports' cameras, fades and layout animation)
	splitscreenviewscache = nil
	splitscreencanvases = {} --(a viewport's canvas remembers how much of the level it showed in the old layout)
	if camerasmoothingstate then
		for i = 1, 4 do
			camerasmoothingstate["view" .. i] = nil
		end
	end
	if splitscreenactive() then
		splitscreen_update(0) --(it snaps every viewport's camera to its player, as the viewports are new)
	elseif wassplit then
		camerasnap(nil, nil, true)
		updatespritebatch()
		queuespritebatchupdate = false
		spritebatchX[1] = math.floor(splitxscroll[1])
		spritebatchY[1] = math.floor(splityscroll[1])
		prevxscroll = splitxscroll[1]
		prevyscroll = splityscroll[1]
	end
end

--changes a setting and does what it takes for it to show straight away. nosave: don't save yet (a slider being dragged)
function accessibility_set(key, value, nosave)
	local item = ITEMS[key]
	if not item then
		return
	end
	if item.kind == "slider" or item.kind == "number" then
		value = snap(item, value)
	elseif item.kind == "checkbox" then
		if value then
			value = true
		else
			value = false
		end
	elseif item.kind == "dropdown" and not validentry(item, value) then
		return
	end
	accessibility[key] = value
	if FROMNITPICKS[key] then
		applynitpicksetting(key)
	end
	if CAMERALAYOUTKEYS[key] then
		accessibility_refreshcameras()
	end
	if not nosave and saveconfig then
		saveconfig()
	end
end

accessibility_defaults()

------------------------------------------------------------
-- what the settings do
------------------------------------------------------------

--reduce motion: animations that scale things fade them instead
function accessibility_reducemotion()
	return accessibility.reducemotion
end

--screen shake: the offset scaled by the intensity, along the chosen direction only
function accessibility_shake(x, y)
	local f = (accessibility.shakeintensity or 100)/100
	x, y = x*f, y*f
	if accessibility.shakedirection == "vertical" then
		x = 0
	elseif accessibility.shakedirection == "horizontal" then
		y = 0
	end
	return x, y
end

--game speed: what gameplay's dt is multiplied by
function accessibility_gamespeed()
	return (accessibility.gamespeed or 100)/100
end

--the width of a text input's cursor, in game pixels
function accessibility_cursorwidth()
	if accessibility.cursorsize == "large" then
		return 3
	elseif accessibility.cursorsize == "extra large" then
		return 4
	end
	return 2
end

--whether a player blinking after a hit is drawn half opaque instead of blinking
function accessibility_halfblink()
	return accessibility.halfopaqueblink
end

--whether the HUD (and score notes) are outlined: the mappack's hudoutline, or the setting
function hudoutlined()
	if hudoutline or accessibility.hudoutline then
		return true
	end
	return false
end

--increase contrast: grey text (unselected options, hints...) is drawn brighter, eased in and out with the glass
--(guiglass.contrast). Returns what to put back afterwards
function accessibility_contrasttext()
	local contrast = 0
	if guiglass and guiglass.contrast then
		contrast = guiglass.contrast()
	end
	if contrast <= 0 then
		return nil
	end
	local r, g, b, a = love.graphics.getColor()
	if math.abs(r-g) < 4 and math.abs(g-b) < 4 and r >= 40 and r < 200 then
		local v = r + (255-r)*0.55*contrast
		love.graphics.setColor(v, v, v, a)
		return {r, g, b, a}
	end
	return nil
end

function accessibility_restoretext(saved)
	if saved then
		love.graphics.setColor(saved[1], saved[2], saved[3], saved[4])
	end
end

------------------------------------------------------------
-- assists and controls
------------------------------------------------------------

local JUMPBUFFER_TIME = 0.15 --a jump pressed this long before landing still happens
local COYOTE_TIME = 0.1 --how long after walking off a ledge a jump still works
local HOLD_REPEAT = 0.3 --hold to swim and hold to fire: seconds between strokes and throws

--coyote time: whether the player walked off a ledge (not jumped) a moment ago, so a jump still counts as from the ground
function accessibility_coyote(p)
	if not accessibility.coyotetime then
		return false
	end
	if not p.falling or p.jumping or p.a11yleftbyjump or not p.a11yairtime then
		return false
	end
	if p.gravitydir ~= "down" or p.water or p.vine or p.fence then
		return false
	end
	return p.a11yairtime <= COYOTE_TIME
end

--jump buffer: a jump pressed in the air that didn't do anything is remembered for a moment
function accessibility_bufferjump(p)
	if accessibility.jumpbuffer and p.gravitydir == "down" and not p.water then
		p.a11yjumpbuffer = love.timer.getTime()
	end
end

--the player just landed: a remembered jump happens next frame (see accessibility_playerupdate)
function accessibility_landed(p)
	p.a11ypitbounced = nil --pit rescue can catch them again
	p.a11ypitrising = nil
	if p.a11yjumpbuffer then
		if accessibility.jumpbuffer and love.timer.getTime() - p.a11yjumpbuffer <= JUMPBUFFER_TIME then
			p.a11ypendingjump = true
		end
		p.a11yjumpbuffer = nil
	end
end

--whether a player's hitbox is inside a solid tile (or a block that acts like one). Semisolids don't count, so a player
--standing in or passing through one is fine
local function insidesolidtile(p)
	--checkintile gives back what the hitbox is in, or false (never nil) when it isn't in anything
	if checkintile(p.x, p.y, p.width, p.height, {}, p, "ignoreplatforms") then
		return true
	end
	return false
end

--the last solid ground a player stood on (respawn where you died and respawn at previous death): where their feet were,
--in which course. A spot where the player is inside a solid tile isn't kept (the last good one stays instead), so a
--respawn never puts them inside a wall.
--mario:floorcollide runs before physics puts the player on top of the tile, so their hitbox still reaches into the
--floor then. Landing only marks the spot (accessibility_markground), and accessibility_playerupdate checks it on the
--next update, once the player has been put on the ground
function accessibility_markground(p)
	p.a11ysafepending = true
end

function accessibility_safeground(p)
	p.a11ysafepending = nil
	if p.gravitydir ~= "down" or p.dead then
		return
	end
	if insidesolidtile(p) then
		return
	end
	local safe = p.a11ysafe
	if not safe then
		safe = {}
		p.a11ysafe = safe
	end
	safe.x = p.x + p.width/2
	safe.y = p.y + p.height
	safe.course = tostring(marioworld) .. "-" .. tostring(mariolevel)
	safe.sub = mariosublevel
end

--whether a safe ground is in the course and area that's loaded
local function safehere(safe)
	return safe and safe.course == tostring(marioworld) .. "-" .. tostring(mariolevel) and safe.sub == mariosublevel
end

--whether a projectile power-up's throw can repeat (hold to fire): not a tail whip, pick up, Cappy or Yoshi
local THROWSIZES = {[3] = true, [4] = true, [7] = true, [13] = true, [15] = true}
--whether a run press right now would grab the thing in reach (see the pick up part of mario:fire)
local function runwouldgrab(p)
	local r = p.pickupready
	if not (r and r.pickupready) then
		return false
	end
	if r.pickupreadyplayers and not r.pickupreadyplayers[p.playernumber] then
		return false
	end
	return not r.parent and not r.carryonlywithrunbutton
end

local function canautofire(p)
	if p.yoshi or p.fence or p.vine or p.statue or p.ducking then
		return false
	end
	--carrying is fine (a cube held with use keeps being held while throwing), except a rigid grab like a shell,
	--which a run press drops. Something in reach that a run press would grab stops the repeats too, so they
	--don't keep grabbing and dropping it
	if (p.pickup and p.pickup.rigidgrab) or runwouldgrab(p) then
		return false
	end
	--in a shoe, throws work as usual (holding up too: the repeats never take the shoe off, see mario:fire)
	if p.shoe == "yoshi" then
		return false
	end
	if p.cappy and not UseButtonCappy then
		return false
	end
	return THROWSIZES[p.size] or p.fireenemy or p.characterdata.fireenemy
end

--every frame for every player (mario:update)
function accessibility_playerupdate(p, dt)
	--the ground marked on the last landing, now that physics has put the player on top of it
	if p.a11ysafepending then
		accessibility_safeground(p)
	end
	if p.dead or not p.controlsenabled then
		p.a11ypendingjump = false
		return
	end
	local n = p.playernumber

	--pit rescue: the bounce is over once the player stops going up (letting go of jump after that changes nothing)
	if p.a11ypitrising and (p.speedy >= 0 or p.gravitydir ~= "down") then
		p.a11ypitrising = nil
	end

	--on the ground, or how long in the air (coyote time)
	if p.falling == false and not p.jumping then
		p.a11yairtime = 0
		p.a11yleftbyjump = false
	else
		p.a11yairtime = (p.a11yairtime or 0) + dt
		if p.jumping then
			p.a11yleftbyjump = true
		end
	end

	--jump buffer: the jump pressed just before landing
	if p.a11ypendingjump then
		p.a11ypendingjump = false
		if accessibility.jumpbuffer and p.falling == false and not p.jumping then
			p:jump()
			if not jumpkey(n) then
				p:stopjump() --let go already: a short hop
			end
		end
	end

	--hold to swim: another stroke every so often while jump is held
	if accessibility.holdtoswim and p.water and not p.frog and jumpkey(n) then
		p.a11yswimtimer = (p.a11yswimtimer or 0) + dt
		if p.a11yswimtimer >= HOLD_REPEAT then
			p.a11yswimtimer = 0
			p:jump()
		end
	else
		p.a11yswimtimer = 0
	end

	--hold to fire: another throw every so often while run is held (the run button itself, even with toggle run)
	if accessibility.holdtofire and controls[n] and checkkey(controls[n]["run"], n, "run") and canautofire(p) then
		p.a11yfiretimer = (p.a11yfiretimer or 0) + dt
		local interval = HOLD_REPEAT
		if accessibility.rapidhold then
			interval = 0 --rapid hold execution: every frame (still within the limit on how many can be out at once)
		end
		if p.a11yfiretimer >= interval then
			p.a11yfiretimer = 0
			if p.fireenemy or p.characterdata.fireenemy then
				p:button("run") --custom power-ups fire from the run button
			end
			p:fire(true) --(never takes a shoe off, even with up held)
		end
	else
		p.a11yfiretimer = 0
	end
end

--toggle run: whether run counts as held for a player
function accessibility_runlatched(i)
	local p = objects and objects["player"] and objects["player"][i]
	if p and p.a11yrunlatched then
		return true
	end
	return false
end

--toggle run: a press of run turns it on or off
function accessibility_runpressed(i)
	if not accessibility.togglerun or gamestate ~= "game" then
		return
	end
	local p = objects and objects["player"] and objects["player"][i]
	if p then
		p.a11yrunlatched = not p.a11yrunlatched
	end
end

--pit rescue: whether the player is in quicksand (rising quicksand, at its current height)
local function inquicksand(p)
	if not objects or not objects["risingwater"] then
		return false
	end
	for _, w in pairs(objects["risingwater"]) do
		if w.sand and w.height > 0 and aabb(p.x, p.y, p.width, p.height, w.x, w.y, w.width, w.height) then
			return true
		end
	end
	return false
end

--pit rescue: a player whose feet reach the bottom of the level bounces back up out of the pit, as high as their highest
--jump (a full-speed run-up with jump held, see mario:jump). It doesn't hurt them: their form stays the same.
--Only once: falling into a pit again before landing on something is a death, as usual.
--It doesn't catch a player who's underwater, in quicksand or has their controls off.
--Returns true when it caught them
function accessibility_pitrescue(p)
	if not accessibility.pitrescue or editormode or minigameplaying or autoscrolling or levelfinished or p.dead then
		return false
	end
	if bigmario or p.gravitydir ~= "down" or p.a11ypitbounced then
		return false
	end
	--no rescue underwater, in quicksand or while the player's controls are off: falling out is a death, as usual
	if underwater or p.water or p.underwater or p.controlsenabled == false or inquicksand(p) then
		return false
	end
	p.a11ypitbounced = true --(until they land again, see accessibility_landed)
	p.y = math.min(p.y, mapheight - p.height) --feet on the bottom of the level, never below it

	--the player's highest jump: the speed mario:jump gives with a full-speed run-up
	local jumpforce, jumpforceadd = p.characterdata.jumpforce, p.characterdata.jumpforceadd
	if currentphysics == 7 then --portal physics (see mario:jump)
		jumpforce, jumpforceadd = portalphysicsjumpforce, portalphysicsjumpforceadd
	end
	playsound(bumperjumpsound)
	p.speedy = -(jumpforce + jumpforceadd)
	--always the jump-held bounce, held or not: letting go of jump during it changes nothing (see accessibility_pitholdsjump)
	p.jumping = true
	p.a11ypitrising = true
	p.falling = true
	p.landed = false
	p.animationstate = "jumping"
	p:setquad()
	p.a11yjumpbuffer = nil
	--no hit: the player keeps their form (and their shoe, helmet or Yoshi)
	return true
end

--pit rescue: bouncing off an enemy, a spring, a note block or a faith plate lets pit rescue catch the player again, like
--landing does. The new bounce isn't the pit bounce, so letting go of jump works as usual again
function accessibility_pitreset(p)
	p.a11ypitbounced = nil
	p.a11ypitrising = nil
end

--pit rescue: whether letting go of jump should be ignored right now (the bounce out of the pit is still going up, and
--it always goes its full height). Once the player stops rising, letting go of jump works as usual
function accessibility_pitholdsjump(p)
	if not p.a11ypitrising then
		return false
	end
	if p.gravitydir ~= "down" or p.speedy >= 0 then
		p.a11ypitrising = nil
		return false
	end
	return true
end

--respawn where you died: where the next try starts after everyone died, or nil
accessibilityrespawn = nil

--every death on the course being played, by every player, oldest first, whether respawn where you died is on or not.
--Each one is where that player last stood on solid ground: {x, y, course, sub, index}, index being its place in the list.
--key is the mappack and course they belong to
accessibilitydeaths = {key = nil}

--the death the players last came back at (its index in accessibilitydeaths), from dying or from "respawn at previous
--death", or nil when they haven't come back at one yet
accessibilityrespawncursor = nil

local function deathcoursekey()
	return tostring(mappack) .. ":" .. tostring(marioworld) .. "-" .. tostring(mariolevel)
end

--deaths only count in a normal course: not in the Course Maker (or testing from it), minigames or the daily challenge
local function deathscount()
	return not editormode and not testlevel and not minigameplaying and not dcplaying
end

--forgets every death and where to respawn: a new course, a game over, a skipped course or the menu
function accessibility_resetdeaths()
	accessibilitydeaths = {key = nil}
	accessibilityrespawncursor = nil
	accessibilityrespawn = nil
end

--true while "start over" is killing the players (see accessibility_startoverupdate)
accessibilitystartingover = false

--the death "respawn at previous death" is killing the players to go back to (see accessibility_startoverupdate), or nil
accessibilityrespawningprevious = nil

--a player died for real: remember where they last stood
function accessibility_playerdied(p)
	if accessibilityrespawningprevious then
		--respawn at previous death: they come back at that death (accessibility_takerespawn moves the cursor to it), and
		--this death isn't kept, so the next press goes to the death before it
		accessibilityrespawn = accessibilityrespawningprevious
		return
	end
	if accessibilitystartingover then
		--starting over: back to the start or the checkpoint, not where they paused, and it isn't kept as a death.
		--"respawn at previous death" goes back to the latest death again
		accessibilityrespawn = nil
		accessibilityrespawncursor = nil
		return
	end
	if not deathscount() or not safehere(p.a11ysafe) then
		return
	end
	local key = deathcoursekey()
	if accessibilitydeaths.key ~= key then
		accessibility_resetdeaths()
		accessibilitydeaths.key = key
	end
	local safe = p.a11ysafe
	local point = {x = safe.x, y = safe.y, course = safe.course, sub = safe.sub, index = #accessibilitydeaths + 1}
	table.insert(accessibilitydeaths, point)
	if accessibility.respawnwheredied then
		accessibilityrespawn = point
	end
end

--the death "respawn at previous death" goes to: the one before the death the players last came back at, or the latest
--death if they haven't come back at one yet. nil when there isn't one
local function previousdeathindex()
	if accessibilitydeaths.key ~= deathcoursekey() then
		return nil
	end
	local i = #accessibilitydeaths
	if accessibilityrespawncursor then
		i = accessibilityrespawncursor - 1
	end
	if i >= 1 then
		return i
	end
	return nil
end

--whether the pause menu shows "respawn at previous death": respawn where you died is on, in a normal course
function accessibility_respawnpreviousshown()
	return accessibility.respawnwheredied and gamestate == "game" and deathscount() and not SERVER and not CLIENT
end

--whether "respawn at previous death" can be pressed: there's a death to go back to, and nothing else is happening
function accessibility_canrespawnprevious()
	if not accessibility_respawnpreviousshown() or levelfinished or everyonedead or warpfade then
		return false
	end
	return previousdeathindex() ~= nil
end

--"respawn at previous death" is waiting for the pause menu to finish closing: the index of the death to go back to
--(see accessibility_startoverupdate), or nil
accessibilityrespawnpreviouspending = nil

--for closing the pause menu without bringing its sounds back. They're stopped, not just forgotten: a forgotten one stays
--paused, so music:update would take a paused intro for a finished one and start its loop
local function droppausedaudio()
	if pausedaudio then
		love.audio.stop(pausedaudio)
		pausedaudio = nil
	end
end

--"respawn at previous death": closes the pause menu, and once it has finished closing, every player dies, with their
--respawn set to the previous death. It's a death like any other (a life is lost, and skip course counts it), and the
--next try starts where they last stood before that death, in its area. The new death isn't kept (see
--accessibility_playerdied)
function accessibility_respawnprevious()
	if not accessibility_canrespawnprevious() then
		return false
	end
	accessibilityrespawnpreviouspending = previousdeathindex()
	accessibilitystartoverpending = false
	pausemenuopen = false
	droppausedaudio() --(the music doesn't come back: everyone dies as soon as the menu has closed)
	return true
end

--whether the pause menu shows "start over": in a normal course (the Course Maker's test has "stop testing level", and
--minigames and the daily challenge have "restart"), not online
function accessibility_startovershown()
	return gamestate == "game" and deathscount() and not SERVER and not CLIENT
end

--whether "start over" can be pressed: nothing else is happening
function accessibility_canstartover()
	return accessibility_startovershown() and not levelfinished and not everyonedead and not warpfade
end

--whether "start over" goes back to a checkpoint: one was reached in this course (a checkpoint entity or a checkpoint flag)
function accessibility_startoverfromcheckpoint()
	return checkpointx ~= nil and checkpointx ~= false
end

--"start over" is waiting for the pause menu to finish closing (see accessibility_startoverupdate)
accessibilitystartoverpending = false

--the pending "start over" forgets the checkpoint and goes back to the very beginning (Ctrl and Shift were held)
local startoverbeginningpending = false
--the players are dying to go back to the beginning: levelscreen_load takes it (accessibility_takestartfrombeginning)
local startfrombeginning = false

--whether Ctrl and Shift (either side) are both held
local function startoverbeginningheld()
	return (love.keyboard.isDown("lctrl") or love.keyboard.isDown("rctrl")) and (love.keyboard.isDown("lshift") or love.keyboard.isDown("rshift"))
end

--levelscreen_load: whether this load goes back to the beginning (and forgets it)
function accessibility_takestartfrombeginning()
	local beginning = startfrombeginning
	startfrombeginning = false
	return beginning
end

--"start over" ("start over from checkpoint" once one was reached): closes the pause menu, and once it has finished
--closing, every player dies. It's a death like any other (a life is lost, and skip course counts it), so the course
--starts again from its start, or from the checkpoint in the checkpoint's area. Respawn where you died doesn't apply to
--it, and it isn't kept as a death (see accessibility_playerdied)
function accessibility_startover()
	if not accessibility_canstartover() then
		return false
	end
	accessibilitystartoverpending = true
	startoverbeginningpending = accessibility_startoverfromcheckpoint() and startoverbeginningheld()
	accessibilityrespawnpreviouspending = nil
	pausemenuopen = false
	droppausedaudio() --(the music doesn't come back: everyone dies as soon as the menu has closed)
	return true
end

--every frame (game_update, after the pause menu's timer): kills every player once the pause menu has finished closing
--after "start over" or "respawn at previous death". Opening the pause menu again before then calls it off
function accessibility_startoverupdate()
	if not accessibilitystartoverpending and not accessibilityrespawnpreviouspending then
		return
	end
	if pausemenuopen then
		--opened again: called off, and the music comes back when it closes
		accessibilitystartoverpending = false
		accessibilityrespawnpreviouspending = nil
		pausedaudio = nil
		return
	end
	if pausemenuopentimer > 0 then
		return --still closing
	end
	local startover = accessibilitystartoverpending
	local point = accessibilityrespawnpreviouspending and accessibilitydeaths[accessibilityrespawnpreviouspending]
	accessibilitystartoverpending = false
	accessibilityrespawnpreviouspending = nil
	if gamestate ~= "game" or levelfinished or everyonedead or warpfade or not (startover or point) then
		playmusic() --(nothing to start over or go back to any more: the music comes back)
		return
	end
	if startover then
		accessibilitystartingover = true
		startfrombeginning = startoverbeginningpending
	else
		accessibilityrespawningprevious = point
	end
	for i = 1, players do
		local p = objects["player"][i]
		if p and not p.dead then
			p:die("killscript")
		end
	end
	accessibilitystartingover = false
	accessibilityrespawningprevious = nil
end

--the area to load after everyone died, when respawning where they died (nil: as usual)
function accessibility_respawnsublevel()
	if accessibility.respawnwheredied and accessibilityrespawn then
		return accessibilityrespawn.sub
	end
	return nil
end

--the level name startlevel loads for a respawn point's course and area ("1-2", or "1-2_3" for a sublevel)
local function respawnlevelname(point)
	if point.sub and point.sub ~= 0 then
		return point.course .. "_" .. tostring(point.sub)
	end
	return point.course
end

--startlevel: where to put the players instead of the start or a checkpoint (and forgets it), or nil. level is the level
--being loaded, as startlevel names it ("1-2" or "1-2_3"). It's checked instead of mariosublevel, which is still 0 while
--the level screen loads a sublevel after a death (it's only set once startlevel is done, see levelscreen.lua)
function accessibility_takerespawn(level)
	local point = accessibilityrespawn
	accessibilityrespawn = nil
	if point and accessibility.respawnwheredied and respawnlevelname(point) == tostring(level) then
		accessibilityrespawncursor = point.index --the death they came back at (see previousdeathindex)
		return point
	end
	return nil
end

--generous stomps: a side hit counts as landing on the enemy when the player is coming down with their feet above its middle
function accessibility_generousstomp(p, a, b)
	if not accessibility.generousstomps or a == "tile" or type(b) ~= "table" then
		return false
	end
	if p.gravitydir ~= "down" or p.speedy <= 0 or p.water then
		return false
	end
	if not (b.stompable or type(b.stomp) == "function") then
		return false
	end
	if not (b.y and b.height) then
		return false
	end
	return p.y + p.height <= b.y + b.height/2
end

--skip course: deaths on the course being played
local coursedeaths = {key = nil, count = 0}

local function coursekey()
	return tostring(mappack) .. ":" .. tostring(marioworld) .. "-" .. tostring(mariolevel)
end

--everyone died on this course
function accessibility_countdeath()
	if coursedeaths.key ~= coursekey() then
		coursedeaths.key = coursekey()
		coursedeaths.count = 0
	end
	coursedeaths.count = coursedeaths.count + 1
end

--whether everyone has died on this course at least as many times as skip course after ... deaths says
local function deathsreached()
	return coursedeaths.key == coursekey() and coursedeaths.count >= accessibility.skipdeaths
end

--whether the pause menu offers to skip this course: always while never skip automatically is ticked, otherwise
--once there have been enough deaths (when the automatic skip didn't happen, on the last life say)
function accessibility_canskip()
	if editormode or testlevel or minigameplaying or dcplaying or SERVER or CLIENT then
		return false
	end
	return accessibility.skipnever or deathsreached()
end

local function skiptonext()
	coursedeaths.key, coursedeaths.count = nil, 0
	accessibility_resetdeaths()
	mariosublevel = 0
	prevsublevel = false
	nextlevel()
end

--"skip course" from the pause menu is fading the screen out: the game stays frozen, as if it was still paused
accessibilityskipfreeze = false

--whether the game is frozen by a "skip course" fade (game_update). It lets go once the fade is over (the next course is
--loading) or never began (transitions are off, so the next course loaded at once)
function accessibility_skipfrozen()
	if accessibilityskipfreeze and (gamestate ~= "game" or not warpfade) then
		accessibilityskipfreeze = false
	end
	return accessibilityskipfreeze
end

--skips to the next course, from the pause menu
function accessibility_skipcourse()
	if gamestate ~= "game" or not accessibility_canskip() then
		return
	end
	pausemenuopen = false
	droppausedaudio()
	accessibilityskipfreeze = true --the game stays frozen while the screen fades out (see accessibility_skipfrozen)
	skiptonext()
end

--everyone died (after accessibility_countdeath): with never skip automatically unticked, the course is skipped by itself
--once there have been enough deaths, unless that was the last life. Returns true when it skipped
function accessibility_autoskip()
	if accessibility.skipnever or not accessibility_canskip() or not deathsreached() then
		return false
	end
	local livesleft = infinitelives or mariolivecount == false
	for i = 1, players do
		if mariolives[i] and mariolives[i] > 0 then
			livesleft = true
		end
	end
	if not livesleft then
		return false --game over, as usual
	end
	notice.new("skipped the course after " .. coursedeaths.count .. " deaths", nil, 4)
	skiptonext()
	return true
end

------------------------------------------------------------
-- display
------------------------------------------------------------

--reduce flashing: a Starman doesn't flash the player's colours
function accessibility_reduceflashing()
	return accessibility.reduceflashing
end

--low time warning: the colour of the timer (nil: the HUD's own)
function accessibility_timecolour()
	if not accessibility.lowtimewarning or gamestate ~= "game" or editormode or infinitetime or notime then
		return nil
	end
	if not mariotime or mariotime <= 0 or mariotime >= 100 then
		return nil
	end
	local pulse = (math.sin(love.timer.getTime()*8) + 1)/2
	return {255, lerp(40, 140, pulse), lerp(40, 140, pulse)}
end

--player indicator: "P<n>" with an arrow under it above every player (game pixels on screen, in the level's draw)
function accessibility_drawplayerindicators(xscroll, yscroll)
	if not accessibility.playerindicator or not objects or not objects["player"] then
		return
	end
	for i = 1, players do
		local p = objects["player"][i]
		if p and p.drawable and not p.dead then
			local colour = {255, 255, 255}
			if mariocolors[i] and mariocolors[i][1] then
				colour = mariocolors[i][1]
			end
			local cx = (p.x + p.width/2 - xscroll)*16
			local top = (p.y - yscroll)*16 - 12
			local lines = {"p" .. i, "↓"}
			for l, line in ipairs(lines) do
				local y = top - 2 - (#lines - l + 1)*8
				properprintFbackground(line, math.floor((cx - utf8.len(line)*4)*scale), math.floor(y*scale), true, colour)
			end
		end
	end
	love.graphics.setColor(255, 255, 255, 255)
end

--aim line: a solid line from the portal gun to where the portal would open, in the portal's colour
--(red with a cross where it can't open)
function accessibility_drawaimline(player, sourcex, sourcey, x, y, possible, xscroll, yscroll)
	local x1, y1 = (sourcex - xscroll)*16*scale, (sourcey - .5 - yscroll)*16*scale
	local x2, y2 = (x - xscroll)*16*scale, (y - .5 - yscroll)*16*scale
	local colour = {255, 60, 60}
	if possible then
		colour = {0, 255, 0}
		local pc = portalcolor and portalcolor[player.playernumber]
		if pc and pc[1] then
			colour = pc[1]
		end
	end
	local oldwidth = love.graphics.getLineWidth()
	local oldstyle = love.graphics.getLineStyle()
	love.graphics.setLineStyle("rough")
	love.graphics.setColor(0, 0, 0, 255)
	love.graphics.setLineWidth(3*scale)
	love.graphics.line(x1, y1, x2, y2)
	love.graphics.setColor(colour[1], colour[2], colour[3], 255)
	love.graphics.setLineWidth(scale)
	love.graphics.line(x1, y1, x2, y2)
	if not possible then
		local c = 3*scale
		love.graphics.setColor(0, 0, 0, 255)
		love.graphics.setLineWidth(3*scale)
		love.graphics.line(x2-c, y2-c, x2+c, y2+c)
		love.graphics.line(x2-c, y2+c, x2+c, y2-c)
		love.graphics.setColor(255, 60, 60, 255)
		love.graphics.setLineWidth(scale)
		love.graphics.line(x2-c, y2-c, x2+c, y2+c)
		love.graphics.line(x2-c, y2+c, x2+c, y2-c)
	end
	love.graphics.setLineWidth(oldwidth)
	love.graphics.setLineStyle(oldstyle)
	love.graphics.setColor(255, 255, 255, 255)
end

------------------------------------------------------------
-- reduce motion: scaling becomes fading
------------------------------------------------------------
--Everything drawn can be faded with graphicsalphamult: setColor multiplies the alpha by it and getColor divides it
--back out, so code that saves and restores a colour still works. It belongs to the love.graphics.push it was set in,
--and goes back to what it was at the matching pop.

graphicsalphamult = 1

local basesetcolor, basegetcolor = love.graphics.setColor, love.graphics.getColor
function love.graphics.setColor(r, g, b, a)
	if type(r) == "table" then
		r, g, b, a = r[1], r[2], r[3], r[4]
	end
	if graphicsalphamult ~= 1 then
		a = (a or 255)*graphicsalphamult
	end
	return basesetcolor(r, g, b, a)
end

function love.graphics.getColor()
	local r, g, b, a = basegetcolor()
	if graphicsalphamult ~= 1 then
		a = a/graphicsalphamult
	end
	return r, g, b, a
end

local basepush, basepop = love.graphics.push, love.graphics.pop
local alphastack, kindstack = {}, {}
function love.graphics.push(kind)
	local n = #alphastack + 1
	alphastack[n] = graphicsalphamult
	kindstack[n] = kind or "transform"
	return basepush(kind)
end

function love.graphics.pop()
	local n = #alphastack
	local outer = alphastack[n] or 1
	local kind = kindstack[n]
	alphastack[n], kindstack[n] = nil, nil
	local inner = graphicsalphamult
	local result = basepop()
	if inner ~= outer then
		if kind ~= "all" then
			--the colour isn't put back by a plain pop: move it from the faded level to the outer one
			local r, g, b, a = basegetcolor()
			basesetcolor(r, g, b, a/inner*outer)
		end
		graphicsalphamult = outer
	end
	return result
end

--fades everything drawn until the next pop by f (0-1)
local function fadeuntilpop(f)
	f = math.max(0.001, math.min(1, f))
	if f >= 1 then
		return
	end
	local r, g, b, a = love.graphics.getColor()
	graphicsalphamult = graphicsalphamult*f
	love.graphics.setColor(r, g, b, a)
end

--how far reduce motion has taken over: 0 full motion, 1 reduced. It glides there when the setting is toggled, so
--nothing on screen snaps from scaling to fading
local MOTIONBLEND_TIME = 0.3
local motionprogress, motiontime

function motion_blend()
	local now = love.timer.getTime()
	local target = 0
	if accessibility.reducemotion then
		target = 1
	end
	if not motionprogress then
		motionprogress = target --the first call: no transition from a setting that was already on
	else
		local step = math.min(now - motiontime, 1/20)/MOTIONBLEND_TIME
		if motionprogress < target then
			motionprogress = math.min(target, motionprogress + step)
		else
			motionprogress = math.max(target, motionprogress - step)
		end
	end
	motiontime = now
	return motionprogress*motionprogress*(3 - 2*motionprogress)
end

--love.graphics.scale for an animation (a popup scaling in, a jelly...): with reduce motion, the scale is shown as a fade
--instead, the smaller side deciding how faded. Call it after a push, like scale
function motion_scale(sx, sy)
	sy = sy or sx
	local blend = motion_blend()
	if blend > 0 then
		fadeuntilpop(lerp(1, math.max(0, math.min(1, sx, sy)), blend))
	end
	if blend < 1 then
		love.graphics.scale(lerp(sx, 1, blend), lerp(sy, 1, blend))
	end
end

--a zoom an animation draws something at (the editor panels zooming in): 1 with reduce motion (they fade already)
function motion_zoom(zoom)
	return lerp(zoom, 1, motion_blend())
end

------------------------------------------------------------
-- colour filter
------------------------------------------------------------
--The frame is drawn into a canvas the size of the window, then put on the window through a daltonisation shader:
--it works out what someone with that colour vision deficiency would see, and moves the colours they'd lose into ones
--they can tell apart. Everything that draws "to the screen" (setCanvas with nothing) draws to that canvas instead.

local FILTERMODES = {protanopia = 1, deuteranopia = 2, tritanopia = 3}
local filtercode = [[
extern float mode; //1 protanopia, 2 deuteranopia, 3 tritanopia
vec4 effect(vec4 color, Image tex, vec2 tc, vec2 sc)
{
	vec4 c = Texel(tex, tc);
	vec3 rgb = c.rgb;
	float L = 17.8824*rgb.r + 43.5161*rgb.g + 4.11935*rgb.b;
	float M = 3.45565*rgb.r + 27.1554*rgb.g + 3.86714*rgb.b;
	float S = 0.0299566*rgb.r + 0.184309*rgb.g + 1.46709*rgb.b;
	float l = L;
	float m = M;
	float s = S;
	if (mode < 1.5) {
		l = 2.02344*M - 2.52581*S;
	} else if (mode < 2.5) {
		m = 0.494207*L + 1.24827*S;
	} else {
		s = -0.395913*L + 0.801109*M;
	}
	vec3 sim = vec3(
		0.0809444479*l - 0.130504409*m + 0.116721066*s,
		-0.0102485335*l + 0.0540193266*m - 0.113614708*s,
		-0.000365296938*l - 0.00412161469*m + 0.693511405*s);
	vec3 err = rgb - sim;
	vec3 shift;
	if (mode < 2.5) {
		shift = vec3(0.0, 0.7*err.r + err.g, 0.7*err.r + err.b);
	} else {
		shift = vec3(err.r + 0.7*err.b, err.g + 0.7*err.b, 0.0);
	}
	return vec4(clamp(rgb + shift, 0.0, 1.0), c.a)*color;
}
]]
local filtershader, filterfailed
local filtercanvas
accessibilityfilteractive = false

local function getfiltershader()
	if not filtershader and not filterfailed then
		local ok, shader = pcall(love.graphics.newShader, filtercode)
		if ok then
			filtershader = shader
		else
			filterfailed = true
			print("colour filter shader failed: " .. tostring(shader))
		end
	end
	return filtershader
end

local basesetcanvas = love.graphics.setCanvas
function love.graphics.setCanvas(...)
	if accessibilityfilteractive and filtercanvas then
		local n = select("#", ...)
		if n == 0 or (...) == nil then
			return basesetcanvas({filtercanvas, stencil = true})
		end
	end
	return basesetcanvas(...)
end

--wraps love.draw (love.load runs it last)
function accessibility_install()
	if accessibility_installed then
		return
	end
	accessibility_installed = true
	local draw = love.draw
	love.draw = function(...)
		local mode = FILTERMODES[accessibility.colourfilter]
		if not mode or android or accessibilityfilteractive or love.graphics.getCanvas() then
			return draw(...)
		end
		local shader = getfiltershader()
		if not shader then
			return draw(...)
		end
		local w, h = love.graphics.getDimensions()
		if not filtercanvas or filtercanvas:getWidth() ~= w or filtercanvas:getHeight() ~= h then
			filtercanvas = love.graphics.newCanvas(w, h)
			filtercanvas:setFilter("nearest", "nearest")
		end
		basesetcanvas({filtercanvas, stencil = true})
		love.graphics.clear(0, 0, 0, 255)
		accessibilityfilteractive = true
		local ok, err = pcall(draw, ...)
		accessibilityfilteractive = false
		basesetcanvas()
		love.graphics.push("all")
		love.graphics.origin()
		love.graphics.setScissor()
		love.graphics.setShader(shader)
		shader:send("mode", mode)
		love.graphics.setBlendMode("replace", "premultiplied")
		love.graphics.setColor(255, 255, 255, 255)
		love.graphics.draw(filtercanvas, 0, 0)
		love.graphics.pop()
		if not ok then
			error(err, 0)
		end
	end
end

------------------------------------------------------------
-- the categorised layout
------------------------------------------------------------

local INDENT = 8 --labels sit this far in from their category
local SCROLLBAR_W = 6 --the page's scrollbar, at the right edge of its viewport
local SLIDER_W = 80 --a slider next to its label
local HEADER_COLOR = {140, 200, 255}
local ITEM_GAP = 3 --space between two settings in the same category
local CATEGORY_GAP = 6 --space between the last setting of a category and the next category's name

local function T(key)
	if TEXT and TEXT[key] then
		return TEXT[key]
	end
	return key
end

local function textw(s)
	return (utf8.len(s) or #s)*8
end

local function wraptext(text, maxchars)
	maxchars = math.max(1, maxchars)
	local lines, line = {}, ""
	for word in tostring(text):gmatch("%S+") do
		if line == "" then
			line = word
		elseif utf8.len(line) + 1 + utf8.len(word) <= maxchars then
			line = line .. " " .. word
		else
			table.insert(lines, line)
			line = word
		end
	end
	if line ~= "" or #lines == 0 then
		table.insert(lines, line)
	end
	return lines
end

local function entrytexts(item)
	local t = {}
	for i, entry in ipairs(item.entries) do
		local key = entry
		if item.display then
			key = item.display[i]
		end
		t[i] = T(key)
	end
	return t
end

local function dropdownchars(item)
	local chars = 1
	for _, s in ipairs(entrytexts(item)) do
		chars = math.max(chars, utf8.len(s) or #s)
	end
	return chars
end

local NUMBER_CHARS = 3 --a number input is 3 characters wide (5 to 100)

local function widgetsize(item)
	if item.kind == "checkbox" then
		return 9, 9
	elseif item.kind == "number" then
		return 3 + NUMBER_CHARS*8 + 2, 13
	elseif item.kind == "slider" then
		return SLIDER_W, 9
	end
	return 13 + dropdownchars(item)*8, 11
end

--Lays the categories out in columns: columns is a list of {x, w} (game pixels), catcolumns says which column each
--category goes in. Positions are relative to the top of the content. Returns the rows, the items in keyboard order
--and the content's height
local function buildlayout(columns, catcolumns)
	local layout = {headers = {}, items = {}, order = {}, height = 0}
	for c, col in ipairs(columns) do
		local y = 0
		local first = true
		for ci, cat in ipairs(CATEGORIES) do
			if catcolumns[ci] == c then
				if not first then
					y = y + CATEGORY_GAP
				end
				first = false
				table.insert(layout.headers, {text = T(cat.label), x = col.x, y = y})
				local headery = y
				y = y + 10
				for ii, key in ipairs(cat.items) do
					if ii > 1 then
						y = y + ITEM_GAP
					end
					local item = ITEMS[key]
					local label = T(item.label)
					local ww, wh = widgetsize(item)
					local avail = col.w - INDENT - 8 - ww --(a gap of 8 between a label and its widget)
					--y: where the row itself starts (top can include the category name, see below). left and right: its
					--column, for finding the row under the mouse (see hoveredkey)
					local row = {key = key, item = item, top = y, y = y, left = col.x, right = col.x + col.w}
					if ii == 1 then
						row.top = headery --scrolling to the first item shows its category too
					end
					if item.kind == "number" then
						--"<label>" on its own line(s), then "[number] <suffix>" under it
						row.lines = wraptext(label, math.floor((col.w - INDENT)/8))
						row.wx, row.ww, row.wh = col.x + INDENT, ww, wh
						row.labely, row.wy = y + 1, y + #row.lines*10
						row.suffix = T(item.suffix)
						row.suffixx = row.wx + ww + 4
						row.suffixy = row.wy + 3
						row.h = #row.lines*10 + wh + 2
					elseif textw(label) <= avail then
						--label and widget on one line
						row.lines = {label}
						row.wx, row.ww, row.wh = col.x + col.w - ww, ww, wh
						if item.kind == "dropdown" then
							row.labely, row.wy, row.h = y + 2, y, 12
						else
							row.labely, row.wy, row.h = y + 1, y, 10
						end
					elseif item.kind == "checkbox" then
						--a checkbox stays on the line: the label wraps beside it
						row.lines = wraptext(label, math.floor(avail/8))
						row.wx, row.ww, row.wh = col.x + col.w - ww, ww, wh
						row.labely, row.wy, row.h = y + 1, y, math.max(10, #row.lines*10)
					else
						--the widget goes under its label, as wide as the column for a slider
						row.lines = wraptext(label, math.floor((col.w - INDENT)/8))
						if item.kind == "slider" then
							ww = col.w - INDENT
						end
						row.wx, row.ww, row.wh = col.x + INDENT, ww, wh
						row.labely, row.wy, row.h = y + 1, y + #row.lines*10, #row.lines*10 + wh + 2
					end
					row.labelx = col.x + INDENT
					y = y + row.h
					row.bottom = y
					layout.items[key] = row
				end
			end
		end
		layout.height = math.max(layout.height, y)
	end
	--keyboard order: column by column, top to bottom
	for c = 1, #columns do
		for ci, cat in ipairs(CATEGORIES) do
			if catcolumns[ci] == c then
				for _, key in ipairs(cat.items) do
					table.insert(layout.order, key)
				end
			end
		end
	end
	return layout
end

------------------------------------------------------------
-- a page of settings: its widgets, scrolling, drawing and keys
------------------------------------------------------------
--A page is {prefix, columns, catcolumns, viewport = {x, y, w, h}}: the widgets are guielements named prefix..setting.

local function pagename(page, key)
	return page.prefix .. key
end

local function slidervalue(item, value)
	return (value - item.min)/(item.max - item.min)
end

local function createwidget(page, key, row)
	local item = row.item
	local name = pagename(page, key)
	local el
	if item.kind == "checkbox" then
		el = guielement:new("checkbox", row.wx, row.wy, function(v)
			accessibility_set(key, v)
		end, accessibility[key])
	elseif item.kind == "dropdown" then
		local start = 1
		for i, entry in ipairs(item.entries) do
			if entry == accessibility[key] then
				start = i
			end
		end
		el = guielement:new("dropdown", row.wx, row.wy, dropdownchars(item), function(i)
			accessibility_set(key, item.entries[i])
			if guielements[name] then
				guielements[name].var = i
			end
		end, start, unpack(item.entries))
		el.displayentries = entrytexts(item)
	elseif item.kind == "number" then
		--a number input like the editor's colour inputs: type a number (Enter sets it), or drag it left and right
		el = guielement:new("input", row.wx, row.wy, NUMBER_CHARS, function(self)
			local n = tonumber(self.value)
			if n then
				accessibility_set(key, n, self.numdragging) --(dragging: saved when it's let go, see updatepage)
			elseif not self.numdragging then
				notice.new("that has to be a number!", notice.red, 3)
			end
			self.value = tostring(accessibility[key])
			if not self.numdragging then
				self.inputting = false
			end
		end, tostring(accessibility[key]), NUMBER_CHARS + 1) --(one more than shows, so a selected 3 digit number can be typed over)
		el.numdrag = {item.min, item.max}
	else
		el = guielement:new("scrollbar", row.wx, row.wy, row.ww, 33, 9, slidervalue(item, accessibility[key]), "hor")
		el.backgroundcolor = {0, 0, 0}
		el.buttonround = true
		el.scrollstepdisabled = true
		el.trackclick = true
		el.centerdisplay = true
		el.min, el.max = item.min, item.max
		el.displayfunction = function(self, v)
			return snap(item, item.min + v*(item.max - item.min)) .. "%"
		end
		el.updatefunc = function(self, v)
			accessibility_set(key, item.min + v*(item.max - item.min), true)
		end
		el.releasefunc = function(self, v)
			accessibility_set(key, item.min + v*(item.max - item.min))
			self.value = slidervalue(item, accessibility[key]) --onto the step it stands for
		end
	end
	guielements[name] = el
	return el
end

local function scrollbarname(page)
	return page.prefix .. "scrollbar"
end

local function removewidgets(page)
	guielements[scrollbarname(page)] = nil
	for key in pairs(ITEMS) do
		local name = pagename(page, key)
		local el = guielements[name]
		if el then
			if el.extended then
				el:close()
			end
			guielements[name] = nil
		end
	end
	page.layout = nil
end

--keeps a page's widgets in place (and in step with the settings) each frame.
--active: whether they can be used at all. selected: the setting the keyboard is on
local function updatepage(page, active, selected, dt)
	if not page.layout or page.language ~= CurrentLanguage then
		removewidgets(page)
		page.layout = buildlayout(page.columns, page.catcolumns)
		page.language = CurrentLanguage
		page.scroll = page.scroll or 0
		page.scrolltarget = page.scrolltarget or 0
	end
	local layout = page.layout
	local vp = page.viewport
	local maxscroll = math.max(0, layout.height - vp.h)

	--the keyboard's row stays in view
	if selected and layout.items[selected] and page.followselection then
		local row = layout.items[selected]
		if row.top < page.scrolltarget then
			page.scrolltarget = row.top
		elseif row.bottom > page.scrolltarget + vp.h then
			page.scrolltarget = row.bottom - vp.h
		end
	end
	page.followselection = false

	--the scrollbar: a gui scrollbar at the right edge of the viewport, only when it doesn't all fit.
	--Dragging it scrolls the page, and otherwise it follows the page (the wheel and the keyboard scroll it)
	local barname = scrollbarname(page)
	local bar = guielements[barname]
	if maxscroll > 0 then
		local handle = math.max(10, math.floor(vp.h*vp.h/layout.height))
		local x = vp.x + vp.w - SCROLLBAR_W
		local sig = x .. "," .. vp.y .. "," .. vp.h .. "," .. handle
		if not (bar and bar.sig == sig) then
			bar = guielement:new("scrollbar", x, vp.y, vp.h, SCROLLBAR_W, handle, page.scroll/maxscroll, "ver")
			bar.sig = sig
			bar.scrollstepdisabled = true --the mouse wheel is handled by the page (see wheelpage)
			guielements[barname] = bar
		end
		bar.active = active
		bar.nohover = not active
		if not active then
			bar.dragging = false
		end
		if bar.dragging then
			page.scrolltarget = bar.value*maxscroll
			page.scroll = page.scrolltarget
		end
	elseif bar then
		guielements[barname] = nil
		bar = nil
	end

	page.scrolltarget = math.max(0, math.min(maxscroll, page.scrolltarget))
	page.scroll = lerp(page.scroll, page.scrolltarget, math.min(1, (dt or 0)*14))
	if math.abs(page.scroll - page.scrolltarget) < 0.05 then
		page.scroll = page.scrolltarget
	end
	if bar and not bar.dragging then
		bar.value = page.scroll/maxscroll
	end

	for key, row in pairs(layout.items) do
		local item = row.item
		local name = pagename(page, key)
		local el = guielements[name] or createwidget(page, key, row)
		el.x = row.wx
		if item.kind == "dropdown" and el.multiy and (el.extended or el:getlistprogress() > 0) then
			--an open list that didn't fit under its header opened upwards: it stays where it opened
		else
			el.y = vp.y + row.wy - page.scroll
		end
		--a dropdown puts itself back where it was made every frame (multiy, for lists that open upwards when they don't
		--fit under the header), so that has to follow the scrolled spot, like the minigame settings' dropdowns
		if item.kind == "dropdown" and not el.extended and el:getlistprogress() == 0 and not el.cutoff then
			local listbottom = el.y + 10*(#el.entries + 1)
			if listbottom > height*16 then
				el.multiy = {el.y, height*16 - 10*(#el.entries + 1)}
			else
				el.multiy = false
			end
		end
		--only usable while all of it is in view
		local inview = row.wy - page.scroll >= -0.5 and row.wy + row.wh - page.scroll <= vp.h + 0.5
		local disabled = isdisabled(key)
		el.active = active and inview and not disabled
		el.nohover = not el.active
		el.forcehover = el.active and selected == key
		if item.kind == "checkbox" then
			el.var = accessibility[key]
		elseif item.kind == "number" then
			if el.numdragging then
				el.a11ydragged = true
			elseif el.a11ydragged then
				el.a11ydragged = nil
				accessibility_set(key, tonumber(el.value) or accessibility[key]) --let go after dragging: save it
			end
			if not (el.inputting or el.numdragging) then
				el.value = tostring(accessibility[key])
			end
			if not el.active and el.inputting then
				el.inputting = false
				typingintextinput = false
			end
		elseif item.kind == "dropdown" then
			if not el.extended then
				for i, entry in ipairs(item.entries) do
					if entry == accessibility[key] then
						el.var = i
					end
				end
			end
		elseif not (el.dragging or el.inputting or (el.valueanim and el.valueanim.common)) then
			el.value = slidervalue(item, accessibility[key])
		end
		if item.kind == "dropdown" and el.extended and not el.active then
			el:close()
		end
	end
end

--draws a page: offx, offy move it (a slide), selected is the setting the keyboard is on
local function drawpage(page, selected, offx, offy)
	local layout = page.layout
	if not layout then
		return
	end
	offx, offy = offx or 0, offy or 0
	local vp = page.viewport

	love.graphics.push()
	love.graphics.translate(offx*scale, offy*scale)
	--cut to the viewport, wherever the transform (the pause menu's scale-in, a slide) puts it
	local x0, y0 = love.graphics.transformPoint(vp.x*scale, vp.y*scale)
	local x1, y1 = love.graphics.transformPoint((vp.x+vp.w)*scale, (vp.y+vp.h)*scale)
	local sx, sy, sw, sh = love.graphics.getScissor()
	love.graphics.intersectScissor(math.min(x0, x1), math.min(y0, y1), math.max(1, math.abs(x1-x0)), math.max(1, math.abs(y1-y0)))

	local top = vp.y - page.scroll
	love.graphics.setColor(HEADER_COLOR)
	for _, header in ipairs(layout.headers) do
		properprintF(header.text, header.x*scale, (top + header.y + 1)*scale)
	end
	for key, row in pairs(layout.items) do
		if isdisabled(key) then
			--greyed out: darker, and only a little lighter when the keyboard is on it
			if selected == key then
				love.graphics.setColor(150, 150, 150, 120)
			else
				love.graphics.setColor(100, 100, 100, 110)
			end
		elseif selected == key then
			love.graphics.setColor(255, 255, 255, 255)
		else
			love.graphics.setColor(100, 100, 100, 255)
		end
		for i, line in ipairs(row.lines) do
			properprintF(line, row.labelx*scale, (top + row.labely + (i-1)*10)*scale)
		end
		if row.suffix then
			properprintF(row.suffix, row.suffixx*scale, (top + row.suffixy)*scale)
		end
	end
	--widgets: open lists are drawn later, on top of everything (guielement.drawopendropdowns)
	for key in pairs(layout.items) do
		local el = guielements[pagename(page, key)]
		if el then
			if isdisabled(key) then
				love.graphics.push()
				fadeuntilpop(0.4) --greyed out
				el:draw()
				love.graphics.pop()
			else
				el:draw()
			end
		end
	end

	--the scrollbar, when it doesn't all fit
	local bar = guielements[scrollbarname(page)]
	if bar then
		bar:draw()
	end

	if sx then
		love.graphics.setScissor(sx, sy, sw, sh)
	else
		love.graphics.setScissor()
	end
	love.graphics.pop()
	love.graphics.setColor(255, 255, 255, 255)
end

local function pagecount(page)
	if not page.layout then
		return 0
	end
	return #page.layout.order
end

local function pagekey(page, index)
	return page.layout and page.layout.order[index]
end

--Enter on a setting: ticks a checkbox, opens a dropdown
local function activate(page, key)
	local item = ITEMS[key]
	if not item or isdisabled(key) then
		return
	end
	if item.kind == "checkbox" then
		accessibility_set(key, not accessibility[key])
	elseif item.kind == "dropdown" then
		local el = guielements[pagename(page, key)]
		if el and el.active and not el.extended then
			el:open(true)
		end
	elseif item.kind == "number" then
		--start typing, with the whole number selected so typing replaces it
		local el = guielements[pagename(page, key)]
		if el and el.active then
			el.inputting = true
			typingintextinput = true
			el.highlight = 1
			el.cursorpos = string.len(tostring(el.value)) + 1
			el.textoffset = 0
		end
	end
end

--Left and Right on a setting: a step of a slider, the next or previous entry of a dropdown, a checkbox flips
local function adjust(page, key, dir, nosave)
	local item = ITEMS[key]
	if not item or isdisabled(key) then
		return
	end
	if item.kind == "checkbox" then
		accessibility_set(key, not accessibility[key])
	elseif item.kind == "slider" or item.kind == "number" then
		local slider = item.kind == "slider" and guielements[pagename(page, key)]
		local from = slider and slider.value
		accessibility_set(key, accessibility[key] + dir*item.step, nosave)
		if slider then
			slider:animatevalue(slidervalue(item, accessibility[key]), from)
		end
	else
		local index = 1
		for i, entry in ipairs(item.entries) do
			if entry == accessibility[key] then
				index = i
			end
		end
		index = index + dir
		if index > #item.entries then
			index = 1
		elseif index < 1 then
			index = #item.entries
		end
		accessibility_set(key, item.entries[index])
	end
end

local function adjust_with_repeat(page, key, dir, isrepeat)
	local item = ITEMS[key]
	if item and item.kind == "slider" and not isdisabled(key) then
		sliderkey_adjust(dir, isrepeat, function(stepdirection)
			adjust(page, key, stepdirection, true)
		end, saveconfig)
	else
		adjust(page, key, dir)
	end
end

local function openpagedropdown(page)
	for key in pairs(ITEMS) do
		local el = guielements[pagename(page, key)]
		if el and el.type == "dropdown" and el.extended then
			return el
		end
	end
end

--the mouse wheel over a page scrolls it (when it doesn't all fit)
local function wheelpage(page, x, y, button)
	if not page.layout or (button ~= "wu" and button ~= "wd") then
		return false
	end
	local vp = page.viewport
	if x < vp.x*scale or x > (vp.x+vp.w)*scale or y < vp.y*scale or y > (vp.y+vp.h)*scale then
		return false
	end
	if page.layout.height <= vp.h then
		return false
	end
	local step = -20
	if button == "wd" then
		step = 20
	end
	page.scrolltarget = page.scrolltarget + step
	return true
end

------------------------------------------------------------
-- descriptions: what a setting does, in a glass box that pops up once it's been hovered or selected for a second
------------------------------------------------------------
--The text is the TEXT key "a11ydesc <setting>" (in every language file). The options menu shows it right of the options
--box, and the pause menu above the pause box (which moves down on the accessibility page to make room, see
--pausemenu_descpan)

local DESC_DELAY = 1 --seconds the same setting has to stay hovered or selected before its description pops up
PAUSEMENU_DESCPAN = 40 --game pixels the top of the pause box moves down on the accessibility page

local function desctext(key)
	return T("a11ydesc " .. key)
end

--the setting under the mouse (game pixels), or nil: inside the viewport, and inside a row (not the gaps between them)
local function hoveredkey(page)
	local layout = page.layout
	if not layout then
		return nil
	end
	local mx, my = love.mouse.getPosition()
	mx, my = mx/scale, my/scale
	local vp = page.viewport
	if mx < vp.x or mx > vp.x + vp.w or my < vp.y or my > vp.y + vp.h then
		return nil
	end
	local y = my - vp.y + page.scroll
	for key, row in pairs(layout.items) do
		if mx >= row.left and mx <= row.right and y >= row.y and y < row.bottom then
			return key
		end
	end
	return nil
end

--every frame: which setting the description is about, once it has waited long enough.
--active: the page can be used. selected: the setting the keyboard is on. Whichever of the mouse and the keyboard was
--used last decides: the setting under the mouse, or the selected one
local function updatedesc(page, active, selected, dt)
	local d = page.desc
	if not d then
		d = {key = nil, timer = 0, want = nil, source = "keyboard"}
		page.desc = d
	end
	local mx, my = love.mouse.getPosition()
	if d.mx and (mx ~= d.mx or my ~= d.my) then
		d.source = "mouse"
	end
	d.mx, d.my = mx, my
	if selected ~= d.lastselected then
		d.source = "keyboard"
	end
	d.lastselected = selected

	local current = nil
	if active and not openpagedropdown(page) then
		if d.source == "mouse" then
			current = hoveredkey(page)
		else
			current = selected
		end
	end
	if current ~= d.key then
		d.key = current
		d.timer = 0
	else
		d.timer = d.timer + (dt or 0)
	end

	--the setting to show a box for. guiglass.popup pops it in and out (one setting's box goes before the next comes)
	d.want = (current ~= nil and d.timer >= DESC_DELAY) and current or nil
end

local function resetdesc(page)
	page.desc = nil
end

--draws a page's description box (game pixels): left edge x, width w, its middle at centery, at most maxlines lines.
--It pops in and out of anchor with a liquid jelly (see guiglass.popup and guiglass.drawpopup)
local function drawdesc(page, x, w, centery, maxlines, alpha, anchor)
	local d = page.desc
	if not d then
		return
	end
	--out of its left side it starts wide and flat, out of its bottom tall and narrow
	local key, sx, sy, popalpha = guiglass.popup(d, d.want, anchor == "leftcenter" and 1.4 or 0.7)
	if not key then
		return
	end
	local lines = wraptext(desctext(key), math.floor((w - 6)/8))
	if maxlines then
		while #lines > maxlines do
			table.remove(lines)
		end
	end
	local h = #lines*10 + 4
	guiglass.drawpopup(x, centery - h/2, w, h, lines, sx, sy, popalpha*(alpha or 1), anchor)
end

------------------------------------------------------------
-- options menu: the accessibility tab
------------------------------------------------------------

ACCESSIBILITY_OPTIONSTAB = 5

local optionspage = {
	prefix = "a11y_",
	columns = {{x = 30, w = 199}}, --(the scrollbar goes right of it)
	catcolumns = {1, 1, 1, 1, 1, 1, 1, 1},
	viewport = {x = 23, y = 33, w = 214, h = 181},
}

local function optionskey(selection)
	return pagekey(optionspage, (selection or 0) - 1)
end

function accessibility_optionsupdate(dt)
	if gamestate == "options" and options_tabshown(ACCESSIBILITY_OPTIONSTAB) then
		local blocked = options_popupopen and options_popupopen()
		local selected
		if optionstab == ACCESSIBILITY_OPTIONSTAB then
			selected = optionskey(optionsselection)
		end
		updatepage(optionspage, not blocked, selected, dt)
		--the description only while the tab is up on its own (not while the tabs slide or a popup is open)
		updatedesc(optionspage, not blocked and optionstab == ACCESSIBILITY_OPTIONSTAB and optionspageanimation == nil,
			selected, dt)
	elseif optionspage.layout then
		removewidgets(optionspage)
		optionspage.scroll, optionspage.scrolltarget = 0, 0
		resetdesc(optionspage)
	end
end

function accessibility_optionsdraw()
	drawpage(optionspage, optionskey(optionsselection))
end

--the description of the hovered or selected setting, right of the options box with its middle halfway down the
--screen, where the controls tab's f6 note goes (menu.lua)
OPTIONS_DESC_X = 241 --(the options box ends at 239)
function accessibility_optionsdrawdescription()
	if gamestate ~= "options" then
		return
	end
	local w = width*16 - OPTIONS_DESC_X - 9
	drawdesc(optionspage, OPTIONS_DESC_X, w, height*16/2, nil, nil, "leftcenter")
end

--the last optionsselection of the tab (1 is the tab row)
function accessibility_optionslastselection()
	return math.max(1, pagecount(optionspage) + 1)
end

function accessibility_optionsfollow()
	optionspage.followselection = true
end

function accessibility_optionsactivate(selection)
	activate(optionspage, optionskey(selection))
end

function accessibility_optionsadjust(selection, dir, isrepeat)
	adjust_with_repeat(optionspage, optionskey(selection), dir, isrepeat)
end

------------------------------------------------------------
-- pause menu: the accessibility page, below the pause menu
------------------------------------------------------------

PAUSEMENU_PAGETIME = 0.25
pausemenupage = 1
pausemenupageanim = nil --{from, to, start} while the pages slide
pausea11yselected = 1 --the setting the keyboard is on (its index), or count+1 for the back button

local pausepage = {
	prefix = "pa11y_",
	columns = {{x = 58, w = 138}, {x = 204, w = 134}}, --(the scrollbar goes right of the second)
	catcolumns = {1, 2, 1, 1, 1, 2, 2, 2}, --motion, gameplay, physics and assists on the left; display, camera, controls and notices on the right
	viewport = {x = 52, y = 18, w = 296, h = 171}, --(y and h follow the pause box, see accessibility_pauseupdate)
	viewporttop = 32, --the viewport's top, laid out for a pause box an eighth of the way down (see pausemenu_boxoffsety)
}

--1 on the accessibility page, 0 on the pause menu
local function pagevalue()
	if pausemenupage == 2 then
		return 1
	end
	return 0
end

--the setting the keyboard is on, on the accessibility page (nil on its back button)
local function pauseselectedkey()
	if not pausepage.layout then
		return nil
	end
	return pausepage.layout.order[pausea11yselected]
end

--how far the pages have slid (0: the pause menu, 1: the accessibility page)
function pausemenu_pageprogress()
	local anim = pausemenupageanim
	if not anim then
		return pagevalue()
	end
	local t = (love.timer.getTime() - anim.start)/PAUSEMENU_PAGETIME
	if t >= 1 then
		pausemenupageanim = nil
		return pagevalue()
	end
	local p = ease_in_out_quad(t)
	if anim.to == 2 then
		return p
	end
	return 1 - p
end

--whether page (1 or 2) is up and not sliding
function pausemenu_pageidle(page)
	pausemenu_pageprogress()
	return pausemenupage == page and not pausemenupageanim
end

--slides to a page: 2 is the accessibility page, 1 the pause menu
function pausemenu_setpage(page, instant)
	if page == pausemenupage then
		return
	end
	local dropdown = openpagedropdown(pausepage)
	if dropdown then
		dropdown:close()
	end
	if instant then
		pausemenupageanim = nil
	else
		pausemenupageanim = {from = pausemenupage, to = page, start = love.timer.getTime()}
	end
	pausemenupage = page
	if page == 2 then
		pausea11yselected = 1
		pausepage.followselection = true
	else
		if pausemenu_a11yrow then
			pausemenuselected = pausemenu_a11yrow()
		end
		pausemenubuttoncol = 1
	end
end

--the buttons at the bottom of the pause box. The bottom row, in the middle of the box: "accessibility" (or "back" on the
--accessibility page), and "skip course" next to it on the pause menu once it's on offer (see accessibility_canskip).
--Stacked above the bottom row, each one in the middle of the box, bottom first: "respawn at previous death" while
--respawn where you died is on (see accessibility_respawnpreviousshown), then "start over" (see
--accessibility_startovershown)
PAUSEBUTTON_A11Y = 1
PAUSEBUTTON_SKIP = 2
PAUSEBUTTON_RESPAWN = 3
PAUSEBUTTON_STARTOVER = 4
pausemenubuttoncol = PAUSEBUTTON_A11Y --the button the keyboard is on, on the pause menu's button rows

local PAUSEBUTTON_BOTTOMGAP = 4 --between the bottom row's bottom edges and the pause box's
local PAUSEBUTTON_GAP = 6 --between the buttons side by side
local PAUSEBUTTON_STACKGAP = 2 --between stacked buttons
local PAUSEBUTTON_DIMALPHA = 110 --a button that can't be pressed yet

local function makebutton(name, label, func)
	local el = guielements[name]
	if not el or el.label ~= label then
		el = guielement:new("button", 0, 0, label, func, 2)
		el.label = label
		guielements[name] = el
	end
	return el
end

local function buttonwidth(el)
	return 3 + el.width + el.space*2
end

local function buttonheight(el)
	return 1 + el.height*10 + el.space*2
end

--the top of the bottom row (game pixels): its bottom edges PAUSEBUTTON_BOTTOMGAP above the pause box's (a button is
--a line tall plus its spacing, 15 pixels)
local function bottomrowy()
	return math.floor(pausemenu_boxbottom()) - PAUSEBUTTON_BOTTOMGAP - 15
end

--whether the pause menu shows "skip course"
function pausemenu_skipshown()
	return pausemenupage == 1 and accessibility_canskip()
end

--whether the pause menu shows "respawn at previous death"
function pausemenu_respawnshown()
	return pausemenupage == 1 and accessibility_respawnpreviousshown()
end

--whether the pause menu shows "start over"
function pausemenu_startovershown()
	return pausemenupage == 1 and accessibility_startovershown()
end

--the top of the highest button at the bottom of the pause menu's own page (game pixels): the bottom row, with every
--stacked button that's on offer above it. It goes by whether they're on offer at all, not by the page that's showing,
--so the pause menu's columns (pausemenu_columnshifts in game.lua) stay where they are while the pages slide. A stacked
--button that hasn't been made yet counts as one line tall
function pausemenu_buttonstop()
	local y = bottomrowy()
	local stack = {}
	if not accessibility.respawnwheredied and accessibility_canskip() then
		--without respawn where you died, "accessibility" sits above "skip course" instead of beside it
		table.insert(stack, {"pause_a11ybutton", true})
	end
	table.insert(stack, {"pause_respawnbutton", accessibility_respawnpreviousshown()})
	table.insert(stack, {"pause_startoverbutton", accessibility_startovershown()})
	for _, b in ipairs(stack) do
		if b[2] then
			local h = 15
			if guielements[b[1]] then
				h = buttonheight(guielements[b[1]])
			end
			y = y - PAUSEBUTTON_STACKGAP - h
		end
	end
	return y
end

--whether a stacked button can be pressed (and so the keyboard can be on it)
local function stackedpressable(col)
	if col == PAUSEBUTTON_RESPAWN then
		return pausemenu_respawnshown() and accessibility_canrespawnprevious()
	elseif col == PAUSEBUTTON_STARTOVER then
		return pausemenu_startovershown() and accessibility_canstartover()
	end
	return false
end

--the buttons the keyboard can be on, as rows from the top down. A row with two buttons has Left and Right between them.
--With respawn where you died on: "start over", "respawn at previous death", then the bottom row ("accessibility" and
--"skip course" side by side). With it off: "start over", "accessibility" and "skip course", one under the other
local function navrows()
	local rows = {}
	for _, col in ipairs({PAUSEBUTTON_STARTOVER, PAUSEBUTTON_RESPAWN}) do
		if stackedpressable(col) then
			table.insert(rows, {col})
		end
	end
	if accessibility.respawnwheredied then
		if pausemenu_skipshown() then
			table.insert(rows, {PAUSEBUTTON_A11Y, PAUSEBUTTON_SKIP})
		else
			table.insert(rows, {PAUSEBUTTON_A11Y})
		end
	else
		table.insert(rows, {PAUSEBUTTON_A11Y})
		if pausemenu_skipshown() then
			table.insert(rows, {PAUSEBUTTON_SKIP})
		end
	end
	return rows
end

--the index of the row a button is in, or nil
local function rowindex(rows, col)
	for i, row in ipairs(rows) do
		for _, c in ipairs(row) do
			if c == col then
				return i
			end
		end
	end
	return nil
end

--the button the keyboard lands on when it moves into a row with two buttons: the one it came up from, or the one on the
--right ("skip course", which is under the right column the keyboard came down from)
local function columninrow(row, preferred)
	for _, c in ipairs(row) do
		if c == preferred then
			return c
		end
	end
	return row[#row]
end

--the bottom row button the keyboard was on before going up out of it, so Down back into it goes to the same one
local stackfrom = nil

--the right edge of the pause menu's left column text that runs between top and bottom (game pixels), or 0. The options
--are drawn at width*8-135, 25 pixels apart, with their second line 10 pixels under the first, moved with the centred
--pause box (see game_draw and pausemenu_leftoffsety)
local function leftcolumnright(top, bottom)
	local right = 0
	local x = width*8 - 135
	for i = 1, #pausemenuoptions do
		local y = pausemenu_optiony(i) + pausemenu_leftoffsety()
		local texts = {TEXT[pausemenuoptions[i]], TEXT[pausemenuoptions2[i]]}
		for t = 1, 2 do
			if texts[t] then
				local liney = y + (t-1)*10
				for line in (tostring(texts[t]) .. "\n"):gmatch("(.-)\n") do --a translation can run over more lines
					if liney < bottom and liney + 8 > top then
						right = math.max(right, x + (utf8.len(line) or #line)*8)
					end
					liney = liney + 10
				end
			end
		end
	end
	return right
end

--The "start over from checkpoint" button turns into "start over" while Ctrl and Shift are held, like a motion
--graphics edit: the button eases to its new width, the letters both labels share glide into place, the other letters
--leave and arrive one after another, and a streak of light crosses the button. Letting go plays it backwards
local STARTOVERMORPH_TIME = 0.45 --seconds
local STARTOVERMORPH_STAGGER = 0.8 --how far behind the first letter the last one starts
local STARTOVERMORPH_SHARED = 3 --the fewest letters in a row that glide instead of being swapped

local function textchars(s)
	local t = {}
	for _, c in utf8.chars(s) do
		table.insert(t, c)
	end
	return t
end

local function easeinoutcubic(t)
	if t < 0.5 then
		return 4*t*t*t
	end
	return 1 - (-2*t + 2)^3/2
end

--goes a little past the end and settles back
local function easeoutback(t)
	local c = 1.70158
	return 1 + (c + 1)*(t - 1)^3 + c*(t - 1)^2
end

--draws the label inside the button (guielement's drawcontent: x, y in game pixels)
local function drawstartovermorph(el, x, y, alpha)
	local m = el.morph
	local from, to = el.morphfrom, el.morphto
	local reduce = accessibility_reducemotion()
	local e = easeinoutcubic(m)
	local mid = x + 1 + el.space + el.width/2
	local fromx, tox = mid - #from*4, mid - #to*4
	local texty = y + 2 + el.space
	if reduce then
		e = m
	end

	local function letter(char, lx, ly, a)
		if a > 0 then
			love.graphics.setColor(255, 255, 255, alpha*math.min(1, a))
			properprintF(char, math.floor(lx*scale), math.floor(ly*scale))
		end
	end

	--cut to the button, wherever the transform (the pause menu's scale-in, the button growing) puts it
	local bw, bh = 3 + el.width + el.space*2, 1 + el.height*10 + el.space*2
	local x0, y0 = love.graphics.transformPoint((x+1)*scale, (y+1)*scale)
	local x1, y1 = love.graphics.transformPoint((x+bw-1)*scale, (y+bh-1)*scale)
	local sx, sy, sw, sh = love.graphics.getScissor()
	love.graphics.intersectScissor(math.min(x0, x1), math.min(y0, y1), math.max(1, math.abs(x1-x0)), math.max(1, math.abs(y1-y0)))

	--the letters both labels share, at the start and at the end
	for i = 1, el.morphprefix do
		local a, b = fromx + (i-1)*8, tox + (i-1)*8
		letter(from[i], lerp(a, b, e), texty, 1)
	end
	for i = 0, el.morphsuffix-1 do
		local a, b = fromx + (#from-1-i)*8, tox + (#to-1-i)*8
		letter(from[#from-i], lerp(a, b, e), texty, 1)
	end

	--the rest: the old ones lift away, the new ones come up from below
	local function swap(chars, startx, incoming)
		local first, last = el.morphprefix+1, #chars - el.morphsuffix
		for i = first, last do
			local delay = (i-first)/math.max(1, last-first)*STARTOVERMORPH_STAGGER
			local t = math.max(0, math.min(1, m*(1+STARTOVERMORPH_STAGGER) - delay))
			local offy, a = 0, 1 - t
			if incoming then
				a = t
			end
			if reduce then --(with reduce motion, a plain crossfade)
				a = incoming and m or 1 - m
			elseif incoming then
				offy = (1 - easeoutback(t))*9
			else
				offy = -easeinoutcubic(t)*9
			end
			letter(chars[i], startx + (i-1)*8, texty + offy, a)
		end
	end
	swap(from, fromx, false)
	swap(to, tox, true)

	--the streak of light
	if not reduce and m > 0 and m < 1 then
		local lx = lerp(x - 12, x + bw + 12, e)
		love.graphics.setColor(255, 255, 255, 70*math.sin(math.pi*m)*alpha/255)
		love.graphics.polygon("fill", lx*scale, y*scale, (lx+7)*scale, y*scale, (lx-1)*scale, (y+bh)*scale, (lx-8)*scale, (y+bh)*scale)
	end

	if sx then
		love.graphics.setScissor(sx, sy, sw, sh)
	else
		love.graphics.setScissor()
	end
	love.graphics.setColor(255, 255, 255, alpha)
end

--sets up the button's two labels once, then moves it towards the one the keys ask for. While the menu doesn't take
--input (closing after the press, say) it stays on the side it was heading for
local function updatestartovermorph(el, active, dt)
	if not el.morph then
		local from, to = textchars(el.label), textchars(T("start over"))
		local shortest = math.min(#from, #to)
		local prefix, suffix = 0, 0
		while prefix < shortest and from[prefix+1] == to[prefix+1] do
			prefix = prefix + 1
		end
		if prefix < STARTOVERMORPH_SHARED then
			prefix = 0
		end
		while suffix < shortest - prefix and from[#from-suffix] == to[#to-suffix] do
			suffix = suffix + 1
		end
		if suffix < STARTOVERMORPH_SHARED then
			suffix = 0
		end
		el.morphfrom, el.morphto = from, to
		el.morphprefix, el.morphsuffix = prefix, suffix
		el.morph, el.morphtarget = 0, 0
		el.text = "" --drawstartovermorph draws it instead
		el.drawcontent = drawstartovermorph
	end
	if active then
		el.morphtarget = (accessibility_canstartover() and startoverbeginningheld()) and 1 or 0
	end
	local step = dt/STARTOVERMORPH_TIME
	if el.morph < el.morphtarget then
		el.morph = math.min(el.morphtarget, el.morph + step)
	else
		el.morph = math.max(el.morphtarget, el.morph - step)
	end
	local w = el.morph
	if not accessibility_reducemotion() then
		w = easeinoutcubic(w)
	end
	el.width = lerp(#el.morphfrom*8, #el.morphto*8, w)
end

local function pausebuttons(active, dt)
	local label = T("accessibility")
	if pausemenupage == 2 then
		label = T("back")
	end
	local main = makebutton("pause_a11ybutton", label, function()
		if pausemenupage == 2 then
			pausemenu_setpage(1)
		else
			pausemenu_setpage(2)
		end
	end)
	local skip
	if pausemenu_skipshown() then
		skip = makebutton("pause_skipbutton", T("skip course"), accessibility_skipcourse)
	else
		guielements["pause_skipbutton"] = nil
	end
	local respawn
	if pausemenu_respawnshown() then
		respawn = makebutton("pause_respawnbutton", T("respawn at previous death"), accessibility_respawnprevious)
	else
		guielements["pause_respawnbutton"] = nil
	end
	local startover
	if pausemenu_startovershown() then
		local text = T("start over")
		if accessibility_startoverfromcheckpoint() then
			text = T("start over from checkpoint")
		end
		startover = makebutton("pause_startoverbutton", text, accessibility_startover)
		if accessibility_startoverfromcheckpoint() then
			updatestartovermorph(startover, active and not pausemenupageanim, dt)
		end
	else
		guielements["pause_startoverbutton"] = nil
	end

	--one button in the middle of the pause box, but kept inside it (4 pixels in from its right edge) and clear of the left
	--column's text beside it, in case a long label can't be in the middle
	local function placecentred(el, y)
		local w, h = buttonwidth(el), buttonheight(el)
		local bx = math.floor(width*8 - w/2)
		bx = math.min(bx, width*8 + 150 - 4 - w)
		bx = math.max(bx, leftcolumnright(y, y + h) + 4)
		el.x, el.y = math.floor(bx), y
	end

	local rowy = bottomrowy()
	local top = rowy --the top of the highest button placed so far
	--puts a button above the highest one so far (a missing one is left out)
	local function stackabove(el)
		if el then
			local y = top - PAUSEBUTTON_STACKGAP - buttonheight(el)
			placecentred(el, y)
			top = y
		end
	end

	if accessibility.respawnwheredied then
		--the bottom row, side by side in the middle
		local total = buttonwidth(main)
		if skip then
			total = total + PAUSEBUTTON_GAP + buttonwidth(skip)
		end
		local x = math.floor(width*8 - total/2)
		main.x, main.y = x, rowy
		if skip then
			skip.x, skip.y = x + buttonwidth(main) + PAUSEBUTTON_GAP, rowy
		end
	else
		--one under the other: "skip course" at the bottom (when it's on offer), "accessibility" above it
		if skip then
			placecentred(skip, rowy)
			stackabove(main)
		else
			placecentred(main, rowy)
		end
	end

	--the stack above, bottom first. (Each one is checked on its own: a table with a missing button in the middle would
	--end a loop over it early, and everything after it would stay in the top left corner)
	stackabove(respawn)
	stackabove(startover)

	--the keyboard can't stay on a button that's gone, or that can't be pressed
	if not rowindex(navrows(), pausemenubuttoncol) then
		pausemenubuttoncol = PAUSEBUTTON_A11Y
	end
	return main, skip, respawn, startover
end

--the keyboard on the pause menu's button rows: Left and Right move along a row with two buttons (the bottom row, with
--respawn where you died on)
function pausemenu_buttonmove(dir)
	local rows = navrows()
	local at = rowindex(rows, pausemenubuttoncol)
	local row = at and rows[at]
	if not row or #row < 2 then
		return
	end
	for n, c in ipairs(row) do
		if c == pausemenubuttoncol then
			pausemenubuttoncol = row[math.max(1, math.min(#row, n + dir))]
			return
		end
	end
end

--the keyboard coming down onto the buttons from the row above: onto the top one, since it's the nearest
function pausemenu_buttonenter()
	stackfrom = nil
	local first = navrows()[1]
	for _, c in ipairs(first) do
		if c == pausemenubuttoncol then
			return --(already on a button of the top row)
		end
	end
	pausemenubuttoncol = first[1]
end

--Up (dir -1) or Down (dir 1) on the buttons: from one row to the next. Returns true when it moved, false when the key
--leaves the buttons as usual (up from the top row, down from the bottom one)
function pausemenu_buttonvertical(dir)
	local rows = navrows()
	local at = rowindex(rows, pausemenubuttoncol)
	if not at then
		return false
	end
	local target = at + dir
	if target < 1 or target > #rows then
		return false
	end
	if #rows[at] > 1 then
		stackfrom = pausemenubuttoncol
	end
	if #rows[target] > 1 then
		pausemenubuttoncol = columninrow(rows[target], stackfrom)
	else
		pausemenubuttoncol = rows[target][1]
	end
	return true
end

--Enter on the pause menu's buttons
function pausemenu_buttonactivate()
	if pausemenubuttoncol == PAUSEBUTTON_SKIP and pausemenu_skipshown() then
		accessibility_skipcourse()
	elseif pausemenubuttoncol == PAUSEBUTTON_RESPAWN and pausemenu_respawnshown() then
		accessibility_respawnprevious()
	elseif pausemenubuttoncol == PAUSEBUTTON_STARTOVER and pausemenu_startovershown() then
		accessibility_startover()
	else
		pausemenu_setpage(2)
	end
end

--a stacked button: greyed out, and takes no clicks, while it can't be pressed
local function updatestacked(el, col, active, onrow)
	if not el then
		return
	end
	el.dimmed = not stackedpressable(col)
	el.active = active and not pausemenupageanim and not el.dimmed
	el.nohover = not el.active
	el.forcehover = el.active and onrow and pausemenubuttoncol == col
end

--every frame the pause menu is on screen. active: the pause menu takes input (fully open, no prompt or popup)
function accessibility_pauseupdate(active, dt)
	--the accessibility page moves with the centred pause box (and with its top, which moves down on this page to make
	--room for the description, see pausemenu_descpan), and ends 2 pixels above the bottom row
	pausepage.viewport.y = pausepage.viewporttop + pausemenu_boxoffsety() + pausemenu_descpan()
	pausepage.viewport.h = bottomrowy() - 2 - pausepage.viewport.y
	local idle2 = pausemenu_pageidle(2)
	local key = pauseselectedkey()
	updatepage(pausepage, active and idle2, key, dt)
	updatedesc(pausepage, active and idle2, key, dt)
	local main, skip, respawn, startover = pausebuttons(active, dt)
	local onrow = pausemenupage == 1 and pausemenu_a11yrow and pausemenuselected == pausemenu_a11yrow()
	main.active = active and not pausemenupageanim
	main.nohover = not main.active
	if pausemenupage == 2 then
		main.forcehover = main.active and pausea11yselected > pagecount(pausepage)
	else
		main.forcehover = main.active and onrow and pausemenubuttoncol == PAUSEBUTTON_A11Y
	end
	if skip then
		skip.active = active and not pausemenupageanim
		skip.nohover = not skip.active
		skip.forcehover = skip.active and onrow and pausemenubuttoncol == PAUSEBUTTON_SKIP
	end
	updatestacked(respawn, PAUSEBUTTON_RESPAWN, active, onrow)
	updatestacked(startover, PAUSEBUTTON_STARTOVER, active, onrow)
end

local PAUSEBUTTONNAMES = {"pause_a11ybutton", "pause_skipbutton", "pause_respawnbutton", "pause_startoverbutton"}

function accessibility_pauseremove()
	if pausepage.layout then
		removewidgets(pausepage)
	end
	for _, name in ipairs(PAUSEBUTTONNAMES) do
		guielements[name] = nil
	end
	pausepage.scroll, pausepage.scrolltarget = 0, 0
	resetdesc(pausepage)
end

--how far the top of the pause box has moved down (game pixels): PAUSEMENU_DESCPAN on the accessibility page, 0 on the
--pause menu, and in between while the pages slide. Its bottom stays where it is, so the box gets shorter by as much.
--It leaves room above the box for the description (see accessibility_pausedrawdescription)
function pausemenu_descpan()
	return PAUSEMENU_DESCPAN*pausemenu_pageprogress()
end

--the description of the hovered or selected setting on the accessibility page, as wide as the pause box and in the
--middle of the room above it. Drawn inside the pause menu's own scaling (game_draw), so it opens and closes with it
function accessibility_pausedrawdescription()
	local boxtop = pausemenu_boxtop() + pausemenu_descpan()
	local w = width*16*PAUSEMENU_WIDTHFRACTION
	local x = (width*16 - w)/2
	local maxlines = math.max(1, math.floor((boxtop - 12)/10)) --(4 above it, 4 below it and the box's own 4)
	drawdesc(pausepage, x, w, boxtop/2, maxlines, pausemenu_pageprogress(), "bottomcenter")
end

--the accessibility page, offy game pixels down (it slides up from below)
function accessibility_pausedraw(offy)
	local key = pauseselectedkey()
	if not pausemenu_pageidle(2) then
		key = nil
	end
	drawpage(pausepage, key, 0, offy)
end

function accessibility_pausedrawbutton()
	for _, name in ipairs(PAUSEBUTTONNAMES) do
		local el = guielements[name]
		if el then
			if el.dimmed then
				el:draw(PAUSEBUTTON_DIMALPHA)
			else
				el:draw()
			end
		end
	end
end

--keys while the accessibility page is up (or sliding). Returns true when it took the key
function accessibility_pausekeypressed(key, isrepeat)
	if pausemenupageanim then
		return true --nothing happens while the pages slide
	end
	if pausemenupage ~= 2 then
		return false
	end
	local dropdown = openpagedropdown(pausepage)
	if dropdown then
		if key == "escape" or isPauseKey(key) then
			dropdown:close()
		end
		return true --the open list has the other keys (see guielement:keypress)
	end

	local count = pagecount(pausepage)
	local selectedkey = pauseselectedkey()
	if key == "down" or key == "s" then
		if pausea11yselected <= count then
			pausea11yselected = pausea11yselected + 1
			pausepage.followselection = true
		end
	elseif key == "up" or key == "w" then
		if pausea11yselected > 1 then
			pausea11yselected = pausea11yselected - 1
			pausepage.followselection = true
		else
			pausemenu_setpage(1) --the pause menu is above
		end
	elseif key == "right" or key == "d" then
		adjust_with_repeat(pausepage, selectedkey, 1, isrepeat)
	elseif key == "left" or key == "a" then
		adjust_with_repeat(pausepage, selectedkey, -1, isrepeat)
	elseif key == "return" or key == "enter" or key == "kpenter" or key == " " then
		if pausea11yselected > count then
			pausemenu_setpage(1)
		else
			activate(pausepage, selectedkey)
		end
	elseif key == "escape" or isPauseKey(key) then
		pausemenu_setpage(1)
	end
	return true
end

------------------------------------------------------------
-- mouse
------------------------------------------------------------

--the mouse wheel over a page of settings that doesn't fit scrolls it. Returns true when it took the click
function accessibility_mousepressed(x, y, button)
	if guielement.getopendropdown and guielement.getopendropdown() then
		return false --an open list scrolls itself
	end
	if gamestate == "options" and optionstab == ACCESSIBILITY_OPTIONSTAB and optionspage.layout then
		return wheelpage(optionspage, x, y, button)
	end
	if gamestate == "game" and pausemenu_takesinput() and pausemenupage == 2 and pausepage.layout then
		return wheelpage(pausepage, x, y, button)
	end
	return false
end