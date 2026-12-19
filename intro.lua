local intro_finish_menu
local introoffsetmult = 0.125 --offset seconds added per character index
local introfactor = 2.5 --the intro's length is its sound's length, rounded up to a multiple of this (seconds)
local intro_mappackloadtask
local intro_mappackloadtarget
local intro_mappackloaded
local intro_started = false

local function intro_menu_background()
	if mappackbackground and mappackselection and mappackbackground[mappackselection] then
		return mappackbackground[mappackselection] .. ".txt"
	end
	return "1-1.txt"
end

local function intro_start()
	introtypewriteduration = 1

	introtimer = 0
	introscaletimer = 0
	introscaleduration = 1
	introtypewritetimer = 0

	introcurve = random_motion_curve()
	introsound = newsound(randomitem(introsoundpaths))
	--math.max keeps it at introfactor even if the sound's length can't be read (-1)
	introduration = math.max(1, math.ceil(introsound:getDuration()/introfactor))*introfactor

	introtransition = false
	introalpha = 255
	intromotion.load()
	playsound(introsound)
	intro_started = true
end

function intro_load()
	gamestate = "intro"
	intro_started = false
	intro_mappackloadtask = nil
	intro_mappackloadtarget = nil
	intro_mappackloaded = nil

	if SkipIntro then
		startwarpfade(intro_finish_menu, false, true)
	else
		if mappackfolder and mappack then
			marioworld, mariolevel, mariosublevel, actualsublevel = 1, 1, 0, 0
			local background = intro_menu_background()
			intro_mappackloadtarget = {folder = mappackfolder, pack = mappack, background = background}
			intro_mappackloadtask = function() loadbackground(background) optionsskins_preload() end
		end
	end
end

function intro_isloading()
	return not intro_started and not SkipIntro
end

function intro_update(dt)
	if SkipIntro then
		return
	end

	if not intro_started then
		if intro_mappackloadtask then
			--runs straight through, never in the background: the window stays unresponsive until it's done
			local task = intro_mappackloadtask
			intro_mappackloadtask = nil
			task()
			intro_mappackloaded = intro_mappackloadtarget
		end
		intro_start()
		return
	end

	introtimer = introtimer + dt
	introscaletimer = introscaletimer + dt --not clamped here, each character clamps its own progress in intro_draw
	introtypewritetimer = math.min(introtypewritetimer + dt, introtypewriteduration)
	intromotion.update(dt)

	-- Transition once the sound finishes.
	if introtimer >= introduration and not (introtransition or introsound:isPlaying() or intro_mappackloadtask) then
		introtransition = true
		startwarpfade(intro_finish_menu, false, true)
	end
end

function intro_mappackassetsloaded(background)
	return intro_mappackloaded
		and intro_mappackloaded.folder == mappackfolder
		and intro_mappackloaded.pack == mappack
		and intro_mappackloaded.background == background
end

--prints a single line of text centered on x, y (game pixels), into the glass text's mask
--scalemult can be a number (same scale for every character) or a function(i) returning the scale of character i, or nil to skip it entirely
local function intro_printcolour(text, x, y, scalemult, spacingmult)
	spacingmult = spacingmult or scalemult
	local length = utf8.len(text) or #text

	for i, char in utf8.chars(text) do
		local charscale = scalemult
		local charalpha = 1
		if type(scalemult) == "function" then
			charscale, charalpha = scalemult(i)
			charalpha = charalpha or 1
		end

		--character is still waiting for its turn, skip it (no colour calculation, no print)
		if SkipIntro or not charscale then
			goto continue
		end

		--a mask for the glass (intromotion.glasstext): red is the letter, green is how solid it is
		love.graphics.setColor(255, 255*charalpha, 0, 255)

		--centre of this character's cell (game pixels), spacing stays fixed while the character itself scales
		--the glyph's own centre is (5, 5), so that is the point anchored to centerx / y
		local centerx = x + ((i - 0.5) - length / 2) * 8 * spacingmult
		local charx = (centerx - 5 * charscale) * scale
		local chary = (y - 5 * charscale) * scale

		properprintF(char, charx, chary, charscale)

		::continue::
	end
end

function intro_draw()
	if not intro_started then
		return
	end

	--the endless motion graphics behind the texts (intromotion.lua)
	intromotion.draw(introalpha/255)

	-- Author name.
	-- Each character zooms in on its own, one after another, introoffsetmult seconds apart.
	local function authorcharscale(i)
		local chartimer = introscaletimer - (i - 1) * introoffsetmult
		if chartimer <= 0 then
			return nil --not its turn yet
		end

		local curve = motion_curve(math.min(chartimer / introscaleduration, 1), introcurve, true, false, true)
		if accessibility_reducemotion() then
			--reduce motion: each character fades in at its full size instead of zooming in
			return 2.5, math.max(0, math.min(1, curve))
		end
		return curve * 2.5
	end

	intromotion.glasstext(112, 2.5, introalpha/255, function()
		intro_printcolour(authorname, 200, 112, authorcharscale, 2.5)
	end)

	-- Typewriter effect.
	local charcount = utf8.len(loadingtext) or #loadingtext
	local visiblechars = math.floor(charcount * math.min(introtypewritetimer / introtypewriteduration, 1))
	local byteend = utf8.offset(loadingtext, visiblechars + 1)

	local visibletext = visiblechars >= charcount and loadingtext or loadingtext:sub(1, (byteend or (#loadingtext + 1)) - 1)

	intromotion.glasstext(168, 1, introalpha/255, function()
		intro_printcolour(visibletext, 200, 168, 1)
	end)
end

function intro_finish_menu()
	introalpha = 0
	intromotion.unload()
	if not intro_mappackassetsloaded(intro_menu_background()) then
		renderoverlay("loading menu...")
	end
	menu_load()
end