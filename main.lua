--[[
	Majority of the content is from Maurice Guégan. If not, it's pretty obvious.
	Credits to him. No stealing!

	Please keep in mind that for obvious reasons, I do not hold the rights to artwork, audio or trademarked elements of the game.
	This license only applies to the code and original other assets, as it should.
	Anyways, enjoy.
	
	
	
	DO WHAT THE FUCK YOU WANT TO PUBLIC LICENSE
              Version 2, December 2004

	Copyright (C) 2004 Sam Hocevar <sam@hocevar.net>

	Everyone is permitted to copy and distribute verbatim or modified
	copies of this license document, and changing it is allowed as long
	as the name is changed.

			DO WHAT THE FUCK YOU WANT TO PUBLIC LICENSE
	TERMS AND CONDITIONS FOR COPYING, DISTRIBUTION AND MODIFICATION

	0. You just DO WHAT THE FUCK YOU WANT TO.]]
	
--[[
	-----------------------------------------------------------------------------
	"LEGENDARY" mod by LukeManiac (that would be me)
	"AWESOME" mod by Alesan99
	
	OTHER COOL DUDES
	-Maurice and Fakeuser for regular turrets
	-Automatik for helping me with the poison mushroom
	-Superjustinbros for some SMBS sprites
	-Qcode for some code and advice
	-Trosh for raccoon sprites from SE
	-Galas for power up sprites
	-Bobthelawyer for mario's hammer physics code
	-KGK64 for Dry beetle sprites
	-Skysometric for animated quad cache code from Mari0 SE Community Edtion
	-Oxiriar and Toonn from the Mari0 Gang Discord for smb3 item sprites
	-NH1507 for toad and toadette character sprites
	-HansAgain for new portal sprites, new mario sprites, banzai bills, and pneumatic tubes
	-Subpixel for bowser3, rotodiscs, ninji, and splunkin sprites
	-Critfish for overgrown portal sprites
	-Britdan for general bugtesting and misc. contributions on github
	-MadNyle for propeller sound effect and mega mushroom
	-fußmatte for helping create a TON of new characters for the font and Esperanto Translation
	-HugoBDesigner for Portugese-Br translation
	-Los for Russian Translation
	-qixils for the automatic GitHub workflows and LÖVE 11.4 update
	-WilliamFr0g and Kant for contributions on GitHub
	-----------------------------------------------------------------------------
]]

--version check
if love._version_major ~= 11 then error("You have an outdated version of Love2d! Get 11.5 and retry.") end

----- COLOR MIGRATION helpers -----
FFIAVAILABLE = pcall(function () require("ffi") end)

local function convertText(text)
	if type(text) == "table" then
		for i, v in ipairs(text) do
			if type(v) == "table" then
				text[i] = {love.math.colorFromBytes(unpack(v))}
			end
		end
	end
	return text
end

----- COLOR MIGRATION for real -----

local defaultSetColor = love.graphics.setColor
function love.graphics.setColor(r, g, b, a)
	if type(r) == "table" then r, g, b, a = unpack(r) end
    return defaultSetColor(love.math.colorFromBytes(r, g, b, a))
end

local defaultGetColor = love.graphics.getColor
function love.graphics.getColor()
	return love.math.colorToBytes(defaultGetColor())
end

local defaultSetBackgroundColor = love.graphics.setBackgroundColor
function love.graphics.setBackgroundColor(r, g, b, a)
	if type(r) == "table" then r, g, b, a = unpack(r) end
    return defaultSetBackgroundColor(love.math.colorFromBytes(r, g, b, a))
end

local defaultGetBackgroundColor = love.graphics.getBackgroundColor
function love.graphics.getBackgroundColor()
	return love.math.colorToBytes(defaultGetBackgroundColor())
end

local defaultClear = love.graphics.clear
function love.graphics.clear(r, g, b, a, ...)
	if r ~= nil and g ~= nil and b ~= nil then
		r, g, b, a = love.math.colorFromBytes(r, g, b, a)
	end
	return defaultClear(r, g, b, a, ...)
end

local defaultPrint = love.graphics.print
function love.graphics.print(text, ...)
	return defaultPrint(convertText(text), ...)
end

local defaultPrintf = love.graphics.printf
function love.graphics.printf(text, ...)
	return defaultPrintf(convertText(text), ...)
end

local defaultNewText = love.graphics.newText
function love.graphics.newText(font, text, ...)
	return defaultNewText(font, convertText(text), ...)
end

local Text = debug.getregistry().Text

local defaultTextSet = Text.set
function Text:set(text, ...)
	return defaultTextSet(self, convertText(text), ...)
end

local defaultTextSetf = Text.setf
function Text:setf(text, ...)
	return defaultTextSetf(self, convertText(text), ...)
end

local defaultTextAdd = Text.add
function Text:add(text, ...)
	return defaultTextAdd(self, convertText(text), ...)
end

local defaultTextAddf = Text.addf
function Text:addf(text, ...)
	return defaultTextAddf(self, convertText(text), ...)
end

local SpriteBatch = debug.getregistry().SpriteBatch

local defaultSpriteBatchSetColor = SpriteBatch.setColor
function SpriteBatch:setColor(...)
	return defaultSpriteBatchSetColor(self, love.math.colorFromBytes(...))
end

local defaultSpriteBatchGetColor = SpriteBatch.getColor
function SpriteBatch:getColor(...)
	return love.math.colorToBytes(defaultSpriteBatchGetColor(self, ...))
end

local ImageData = debug.getregistry().ImageData -- TODO: use FFI by default? not sure if fetching the pointer constantly will actually be efficient

local defaultImageDataSetPixel = ImageData.setPixel
function ImageData:setPixel(x, y, ...)
	return defaultImageDataSetPixel(self, x, y, love.math.colorFromBytes(...))
end

local defaultImageDataGetPixel = ImageData.getPixel
function ImageData:getPixel(...)
	return love.math.colorToBytes(defaultImageDataGetPixel(self, ...))
end

local defaultImageDataMapPixel = ImageData.mapPixel
function ImageData:mapPixel(pixelFunction, ...)
	return defaultImageDataMapPixel(self, function(x, y, r, g, b, a)
		local nr, ng, nb, na = pixelFunction(x, y, love.math.colorToBytes(r, g, b, a))
		if nr == nil then return r, g, b, a end
		return love.math.colorFromBytes(nr, ng, nb, na)
	end, ...)
end

-- TODO: ParticleSystem, linear/gamma functions, points, newMesh, [gs]etVertex

----- MAIN -----

require("utils")
require("accessibility") --settings that have to be there before the config is read (see accessibility.lua)
hardloadhttps()

local debugconsole = false --debug
if debugconsole then debuginputon = true; debuginput = "print()"; print("DEBUG ON") end

VERSION = 13.2001
VERSIONSTRING = "13.2 (10/13/24)"
ANDROIDVERSION = 18

android = (love.system.getOS() == "Android" or love.system.getOS() == "iOS") --[DROID]
androidtest = false--testing android on pc
logstring = ""
nologdump = false

CRASHLIMIT = 25
LOGLIMIT = 25

function writenumberedfile(dir, limit, content)
	love.filesystem.createDirectory(dir)
	local numbers = {}
	for _, name in ipairs(love.filesystem.getDirectoryItems(dir) or {}) do
		local n = string.match(name, "^(%d+)%.txt$")
		if n then
			table.insert(numbers, tonumber(n))
		end
	end
	table.sort(numbers)

	local excess = math.max(#numbers - limit + 1, 0)
	for i = 1, excess do
		love.filesystem.remove(dir .. "/" .. numbers[i] .. ".txt")
	end

	local count = 0
	for i = excess + 1, #numbers do
		count = count + 1
		if numbers[i] ~= count then
			local old = dir .. "/" .. numbers[i] .. ".txt"
			local data = love.filesystem.read(old)
			love.filesystem.write(dir .. "/" .. count .. ".txt", data or "")
			love.filesystem.remove(old)
		end
	end

	love.filesystem.write(dir .. "/" .. (count + 1) .. ".txt", content or "")
end

--HUD overlay show/hide animation
OVERLAY_ANIM_DURATION = 0.25
overlayanim = {
	fps = {timer = 0, curve = "quad", want = false},
	memory = {timer = 0, curve = "quad", want = false},
	drawcalls = {timer = 0, curve = "quad", want = false},
	battery = {timer = 0, curve = "quad", want = false},
	time = {timer = 0, curve = "quad", want = false},
	coords = {timer = 0, curve = "quad", want = false},
}

local function overlayanim_update(dt)
	local pairs_list = {
		{overlayanim.fps, ShowFPS},
		{overlayanim.memory, ShowMemory},
		{overlayanim.drawcalls, ShowDrawCalls},
		{overlayanim.battery, ShowBattery},
		{overlayanim.time, ShowTime},
		{overlayanim.coords, ShowPlayerCoords},
	}
	for _, item in ipairs(pairs_list) do
		local anim, want = item[1], not not item[2]
		if want ~= anim.want then
			anim.want = want
		end
		local dir = want and 1 or -1
		anim.timer = math.max(0, math.min(anim.timer + dt * dir, OVERLAY_ANIM_DURATION))
	end
end

local function overlayanim_progress(anim)
	if OVERLAY_ANIM_DURATION <= 0 then
		return bool2int(anim.want)
	end
	local t = anim.timer / OVERLAY_ANIM_DURATION
	return ease_in_out_quad(t)
end

function getFilesRecursive(folder, extension, includeext, basename_only)
    local files = {}
	if includeext == nil then includeext = true end

    local function scan(directory)
        local items = love.filesystem.getDirectoryItems(directory)

        for _, item in ipairs(items) do
            local path = directory .. "/" .. item
            local info = love.filesystem.getInfo(path)

            if info.type == "directory" then
                scan(path)

			elseif info.type == "file" then
                local ext = item:match("%.([^%.]+)$")

                if not extension or (ext and ext:lower() == extension:lower()) then
                    local result = basename_only and item or path

                    if not includeext then
                        result = result:gsub("%.[^%.]+$", "")
                    end

                    table.insert(files, result)
                end
            end
        end
    end

    scan(folder)
    return files
end

function love.load()
	marioversion = 1007
	versionstring = "version 1.7"
	shaderlist = love.filesystem.getDirectoryItems( "shaders/" )
	dlclist = {"dlc_a_portal_tribute", "dlc_acid_trip", "dlc_escape_the_lab", "dlc_scienceandstuff", "dlc_smb2J", "dlc_the_untitled_game"}
	
	magicdns_session_chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	magicdns_session = ""
	for i = 1, 8 do
		rand = math.random(string.len(magicdns_session_chars))
		magicdns_session = magicdns_session .. string.sub(magicdns_session_chars, rand, rand)
	end
	--use love.filesystem.getIdentity() when it works
	magicdns_identity = love.filesystem.getSaveDirectory():split("/")
	magicdns_identity = string.upper(magicdns_identity[#magicdns_identity])
	
	local rem
	for i, v in pairs(shaderlist) do
		if v == "init.lua" then
			rem = i
		else
			shaderlist[i] = string.sub(v, 1, string.len(v)-5)
		end
	end
	
	table.remove(shaderlist, rem)
	table.insert(shaderlist, 1, "none")
	currentshaderi1 = 1
	currentshaderi2 = 1
	
	if android and not androidtest then
		love.filesystem.setIdentity("mari0_android") --[DROID]
	else
		love.filesystem.setIdentity("mari0")
	end
	
	local ok, result = pcall(loadconfig)
	if not ok then
		print("Corrupt settings: " .. tostring(result))
		players = 1
		defaultconfig()
	end
	
	saveconfig()
	width = 25
	height = 14 --?
	fsaa = 0
	fullscreen = false
	if scale == 2 and resizable then
		changescale(5, fullscreen)
	else
		changescale(scale, fullscreen)
	end

	love.window.setTitle("Mari0 AE: Legendary Edition")
	
	love.window.setIcon(love.image.newImageData("graphics/icon.png"))
	
	love.graphics.setDefaultFilter("nearest", "nearest")
	
	love.graphics.setBackgroundColor(0, 0, 0)
	
	--UTF8 Font
	fontimage = love.graphics.newImage("graphics/SMB/font.png")
	fontbackimage = love.graphics.newImage("graphics/SMB/fontback.png")
	
	font = love.graphics.newFont("font.fnt", "graphics/SMB/font.png")
	fontback = love.graphics.newFont("font.fnt", "graphics/SMB/fontback.png")
	fontCAP = love.graphics.newFont("fontcap.fnt", "graphics/SMB/font.png")
	fontbackCAP = love.graphics.newFont("fontcap.fnt", "graphics/SMB/fontback.png")
	--gamefont = font
	--gamefontback = fontback
	--gamefontCAP = fontCAP
	--gamefontbackCAp = fontbackCAP
	love.graphics.setFont(font)

	utf8 = require("utf8")
	local t = require("libs.utf8_simple")
	utf8.chars = t.chars
	utf8.sub = t.sub
	fontglyphs = [[
		ABCDEFGHIJKLMNOPQRSTUVWXYZ
		abcdefghijklmnopqrstuvwxyz
		0123456789 ⇒←→↑↓
		.!?,:;'"-_+=><#%&*()[]{}/\
		@©~¡¿°^$£€¥
		ÁÂÀÄÅÃÆÇÉÊÈËÍÎÌÏÑÓÔÒÖÕØŒÚÛ
		ÙÜŠÝŸẞÞÐĆŃŚŹĄĘŁĈĜĤĴŜŬŽİŞƏĞ
		áâàäåãæçéêèëíîìïñóôòöõøœúû
		ùüšýÿßþðćńśźąęłĉĝĥĵŝŭžışəğ
		АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШ
		ЩЪЫЬЭЮЯ№«»„
		абвгдеёжзийклмнопрстуфхцчш
		щъыьэюя
	]]
	fontglyphs = fontglyphs:gsub("	","")
	fontquads = {}
	fontquadsback = {}
	fontindexCAP = {} --all uppercase
	fontindexOLD = {} --old font with all uppercase and U=up D=down A=, B=-
	--local out = string.format("chars count=%s\n", utf8.len(fontglyphs:gsub("\n",""))) --Export font.fnt (doesn't)
	local s = fontglyphs:split("\n")
	for line = 1, #s do
		for i, c, b in utf8.chars(s[line]) do
			fontquads[c] = love.graphics.newQuad((i-1)*10+1, (line-1)*10+1, 8, 8, fontimage:getWidth(),fontimage:getHeight())
			fontquadsback[c] = love.graphics.newQuad((i-1)*10, (line-1)*10, 10, 10, fontimage:getWidth(),fontimage:getHeight())
			--UPPER CASE
			local ci = c
			if line == 2 then
				ci = utf8.sub(s[1],i,i)
			elseif line == 8 or line == 9 then
				ci = utf8.sub(s[line-2],i,i)
			elseif line == 12 or line == 13 then
				ci = utf8.sub(s[line-2],i,i)
			end
			fontindexCAP[c] = ci
			--export font.fnt layout
			--out = out .. string.format("char id=%d x=%d y=%d width=10 height=10 xoffset=-1 yoffset=0 xadvance=8 page=0 chnl=15\n", utf8.codepoint(c), (i-1)*10, (line-1)*10)
			--Capitals
			--local qx,qy = fontquads[ci]:getViewport()
			--out = out .. string.format("char id=%d x=%d y=%d width=10 height=10 xoffset=-1 yoffset=0 xadvance=8 page=0 chnl=15\n", utf8.codepoint(c), qx-1,qy-1)
		end
	end
	--love.system.setClipboardText(out)
	fontindexCAP["{"] = "←"
	fontindexCAP["}"] = "→"
	for j, w in pairs(fontindexCAP) do
		fontindexOLD[j] = w
	end
	fontindexOLD["A"] = ","
	fontindexOLD["B"] = "-"
	fontindexOLD["D"] = "↓"
	fontindexOLD["U"] = "↑"

	math.randomseed(os.time());math.random();math.random()
	
	--intro
	loadingtexts = {"nah jit trippin", "williamfrog is a legendary creator", "go check out m0rtal engine!", "sonion im crine", "oewertom be making anything these days", "you look like a ticklish neck", "###############", "wondersick be making literally anything", "linganguliguliguli wacha lingangu lingangu", "diamonds! that's la peace", "nothin' beats a jet2holiday", "homer let the barts out", "cityboiiiiii", "food don't sing but chicken wraps", "it's-a me mario", "fairs", "faahhhhhhh", "i just hit the jackpot hey hey hey hey", "what da dog doin", "it's the one and only do double g", "did he just say that his last name is burger", "must've been the wind", "chicken butt", "kaboom kablow", "why? why? tell em that it's human nature", "stop taking everything down pls nintendo", "he took a bite of a boneless wing", "helo pigeoon e e e", "already messed up, next year be my year fr", "du bist gut genug", "do u know dawae", "rahhhhhhhh", "sdiybt", "my mom is kinda homeless", "new year same me", "gg frickin ez", "hey it's me it's verity", "john pork is calling", "sheldon lee cooper you dawg", "watchin netflix and tiki takis", "ngl ima take a nap lmk", "i can't do nathan", "insert bark fart here", "adrian", "enrique", "digi digi hey", "totoya haha", "suiii", "cristiano ronaldo sewey", "dada put me on that misery", "lesbian space princess is dogwater", "when i was six, i ate a bag of plums!", "*click* noice"}
	
	loadingtext = randomitem(loadingtexts)
	
	--require ALL the files!
	require "shaders"
	require "spriteloader"
	require "variables"
	require "mappack"
	require "class"
	require "sha1"
	require "netplay"
	JSON = require "JSON"
	require "notice"
	require "overlaytask"
	require "languages"
	
	local luas = {"intro", "intromotion", "menu", "levelscreen", "game", "splitscreen", "editor", "physics", "online", "quad", "animatedquad", "entity", "dailychallenge", "portalwall", "tile", "mario", "mushroom", "hatconfigs", "flower", "star", "coinblockanimation", "scrollingscore", "platform", "platformspawner", "portalparticle", "portalprojectile", "box", "emancipationgrill", "door", "button", "groundlight", "wallindicator", "walltimer", "lightbridge", "faithplate", "laser", "laserdetector", "gel", "geldispenser", "cubedispenser", "pushbutton", "screenboundary", "fireball", "gui", "blockdebris", "firework", "vine", "spring", "seesaw", "seesawplatform", "bubble", "rainboom", "miniblock", "notgate", "musicloader", "smbsitem", "donut", "levelball", "leaf", "mariotail", "windleaf", "energylauncher", "energycatcher", "blocktogglebutton", "squarewave", "delayer", "coin", "funnel", "longfire", "pedestal", "portalent", "text", "regiontrigger", "tiletool",   "enemytool", "randomizer", "yoshi", "musicchanger", "mariohammer", "regiondrag", "flipblock", "characters", "checkpoint", "onlinemenu", "lobby", "magic", "doorsprite", "enemies", "enemy", "itemanimation", "cappy", "emancipationfizzle", "emancipateanimation", "ceilblocker", "belt", "hatloader", "poof", "animationguiline", "animation", "animationsystem", "animationtrigger", "dialogbox", "portal", "orgate", "andgate", "animatedtiletrigger", "rsflipflop", "animatedtimer", "collectable", "powblock", "smallspring", "risingwater", "redseesaw", "snakeblock", "frozencoin", "entitytooltip", "spawnanimation", "camerastop", "clearpipe", "track", "tilemoving", "laserfield", "checkpointflag", "ice", "pipe", "errorwindow", "filebrowser", "minigames", "utilsmenu", "customhud"}
	for i = 1, #luas do
		require(luas[i])
	end
	print("done loading .luas!")

	love.graphics.clear(0, 0, 0)
	love.graphics.present()

	local enemyluas = love.filesystem.getDirectoryItems("enemies")
	for i = 1, #enemyluas do
		require("enemies." .. enemyluas[i]:sub(1, enemyluas[i]:len()-4))
	end
	print("done loading enemies!")

	--json error window
	JSONcrashgame = true
	jsonerrorwindow = errorwindow:new("","")
	
	--internet connection
	http = require("socket.http")
	http.TIMEOUT = 1

	credited = true
	http.TIMEOUT = 7
	
	graphicspack = "SMB" --SMB, ALLSTARS
	playertypei = 1
	playertype = playertypelist[playertypei] --portal, minecraft
	
	soundenabled = volume ~= 0
	love.filesystem.createDirectory("mappacks")
	love.filesystem.createDirectory("saves")
	
	love.filesystem.createDirectory("alesans_entities")
	love.filesystem.createDirectory("alesans_entities/mappacks")
	love.filesystem.createDirectory("alesans_entities/saves")
	love.filesystem.createDirectory("alesans_entities/onlinemappacks")
	love.filesystem.createDirectory("alesans_entities/characters")
	love.filesystem.createDirectory("alesans_entities/hats")
	
	--[[copy included zip dlcs to save folder (because of course you can't mount from source directory :/)
	local zips = love.filesystem.getDirectoryItems("alesans_entities/dlc_mappacks")
	if #zips > 0 then
		for j, w in pairs(zips) do
			if not love.filesystem.getInfo("alesans_entities/onlinemappacks/" .. w) then
				local filedata = love.filesystem.newFileData("alesans_entities/dlc_mappacks/" .. w)
				love.filesystem.write("alesans_entities/onlinemappacks/" .. w, filedata)
				if j == 1 and not love.filesystem.getInfo("alesans_entities/onlinemappacks/" .. w) then
					break
				end
			end
		end
	end]]

	--mount dlc zip files
	if onlinedlc then
		mountalldlc()
	end
	
	if checkmappack and love.filesystem.getInfo(mappackfolder .. "/" .. checkmappack .. "/") then
		mappack = checkmappack
		checkmappack = nil
		saveconfig()
	end

	if love.filesystem.getInfo("suspend") then
		convertoldsuspendfile()
	end

	--check date for daily challenges
	datet = {os.date("%m"),os.date("%d"),os.date("%Y")}
	DChigh = {"-", "-", "-"}
	DChightemp = false
	if love.filesystem.getInfo("alesans_entities/dc.txt") then
		local s = love.filesystem.read("alesans_entities/dc.txt")
		local s2 = s:split("~")
		DCcompleted = tonumber(s2[1])
		if s2[2] == datet[1] .. "/" .. datet[2] .. "/" .. datet[3] then
			DChigh[1] = "finished"
			DChightemp = true
		end
	else
		DCcompleted = 0
	end
	DCchalobjective = select(2, getdailychallenge())
	DCchalobjectivet = {""} --wrap the text so it won't look ugly in the menu
	local splt = DCchalobjective:split(" ")
	local i = 1
	while splt[i] do
		if (DCchalobjectivet[#DCchalobjectivet] .. splt[i] .. " "):len() <= 15 then
			DCchalobjectivet[#DCchalobjectivet] = DCchalobjectivet[#DCchalobjectivet] .. splt[i] .. " "
			i = i + 1
		else
			table.insert(DCchalobjectivet, "")
		end
	end
	
	--nitpicks
	loadnitpicks()
	accessibility_afternitpicks() --the settings that come from nitpicks (smooth camera...) start as them

	--every world of every mappack: the nitpick does what the konami code would, and once it's done (either way),
	--every mappack is unlocked again every time the game starts, so mappacks added since are unlocked too
	if UnlockAllWorldsPersistently and not unlockallworldspersistently then
		unlockallworlds_setpersistent()
	elseif unlockallworldspersistently and unlockallmappackworlds() > 0 then
		saveconfig()
	end

	--the settings came from legendary edition's backup (Mari0 AE saved options.txt last): put them back in options.txt
	if optionsbackuprestored then
		optionsbackuprestored = false
		saveconfig()
		notice.new("mari0 ae changed your settings.\nrestored them from the\nlegendary edition backup!", notice.white, 6)
	end
	--leave overlay timers at 0 so enabled nitpicks (showfps/showbattery/showtime/showplayercoords)
	--still play their entrance animation on launch instead of snapping in fully visible

	if BackwardSmoothing and not CameraSmoothing then
		notice.new("backward smoothing needs smooth camera:\nturn on smooth camera to use it!", notice.red, 6)
	end

	loadcustomplayers()
	
	editormode = false
	yoffset = 0
	love.graphics.setPointSize(3*scale)
	love.graphics.setLineWidth(3*scale)
	
	uispace = math.floor(width*16*scale/4)
	guielements = {}
	
	--limit hats
	for playerno = 1, players do
		for i = 1, #mariohats[playerno] do
			if mariohats[playerno][i] > hatcount then
				mariohats[playerno][i] = hatcount
			end
		end
	end
	
	defaultcustomtext("initial")
	loadcustomtext()

	--custom players
	--loadplayer()
	
	--Backgroundcolors
	backgroundcolor = {}
	backgroundcolor[1] = {92, 148, 252}
	backgroundcolor[2] = {0, 0, 0}
	backgroundcolor[3] = {32, 56, 236}
	backgroundcolor[4] = {0, 0, 0} --custom
	--[[backgroundcolor[5] = {60, 188, 252}
	backgroundcolor[6] = {168, 228, 252}
	backgroundcolor[7] = {252, 216, 168}
	backgroundcolor[8] = {252, 188, 176}
	backgroundcolor[9] = {24, 60, 92}]]
	
	--IMAGES--
	
	menuselectimg = love.graphics.newImage("graphics/" .. graphicspack .. "/menuselect.png")
	mappacknoicon = love.graphics.newImage("graphics/GUI/mappacknoicon.png")
	mappackonlineicon = love.graphics.newImage("graphics/GUI/mappackonlineicon.png")
	mappackloadingicon = love.graphics.newImage("graphics/GUI/mappackloading.png")
	customenemyiconimg = love.graphics.newImage("graphics/GUI/customenemy.png")

	pathmarkerimg = love.graphics.newImage("graphics/GUI/pathmarker.png")
	trackmarkerimg = love.graphics.newImage("graphics/GUI/trackmarker.png")
	antsimg = love.graphics.newImage("graphics/GUI/ants.png")

	markbaseimg = love.graphics.newImage("graphics/markbase.png")
	markoverlayimg = love.graphics.newImage("graphics/markoverlay.png")
	
	--tiles
	smbtilesimg = love.graphics.newImage("graphics/" .. graphicspack .. "/smbtiles.png")
	portaltilesimg = love.graphics.newImage("graphics/" .. graphicspack .. "/portaltiles.png")
	entitiesimg = love.graphics.newImage("graphics/" .. graphicspack .. "/entities.png")
	tilequads = {}
	
	rgblist = {}
	
	--add smb tiles
	loadtiles("smb", "initial")
	--add portal tiles
	loadtiles("portal", "initial")
	--add entities
	entityquads = {}
	loadtiles("entity", "initial")
	
	--formated entities list
	--textkey: the category's own TEXT key ("entity category <name>"). Custom enemy categories (enemies.lua) are named
	--after the mappack's folders, so they have no textkey and are shown as they're written, never translated
	entitiesform = {
		{name = "level markers", textkey = "entity category level markers",
			1,8,100,312,11, --erase and start
			21,--[[161,]]31,--[[233,256,]]81, --pipes (possibly combine them later?)
			257, --celing block (possibly camera block too?)
			23,24,25, 89, 33,34, 95,96, 131,132, 159,160, --zones
			35, --drag in
			304,--camera stop
			},
		{name = "platforming elements", textkey = "entity category platforming elements",
			309,--[[18,19,]]32,41,--[[42,]]92,80,289, --platforms
			258,137, --donut
			148,278, --block like entities
			266,287, --conveyors
			290, --snake block
			93,122,281,282, --springs
			14,219,--vines
			163,248,249,250, --doors
			79,--[[82,]]265,191, 228,  --fire
			315, --grinder
			285,164, --water
			211,292,293, 178,208,279,179,180,--buttons
			300,301, --helmet boxes
			302,--clear pipe
			306,317--tracks!
			},
		{name = "items", textkey = "entity category items",
			--[[297,]]2,3,101,4,187,296,5, --regulars
			121,269,217,218,113, --smbs items
			299,202,155,141,151,252,253,254,255,239,311,193,286,307,308, --new powerups
			207, --yoshi
			154, --? Ball
			},
		{name = "enemies", textkey = "entity category enemies",
			6,--[[9,]]103,114,237,118,--[[119,]] --goomba
			7,--[[10,]]117,78,158,116, 12,--[[13,]]77, 156,--[[157,]] --koopa, red, blue
			98,--[[99,]]263,261,115, --spiny
			75,--[[76,]]209,262,130, --beetle
			212,--[[213,]] --spiketop
			70,102,123,124,147,149,129,305, --plants
			15,120,241,138,221, --hammer bros
			16,17,298,184, 94,162,242, --fishies (and bloopers)
			22,83,264, 109,110, --lakitu and sun
			188, --fuzzy
			60,246,104,105,150,--[[192,]]303,145,--[[146,]] --bullets and military stuff
			142,260,247, 111,--[[112,]]--boos and splunkins
			--[[125,]]224,283,284,234,259, 127,--[[128,]]288,126,133,--[[134,]]235,--[[236,]]135,136, 97, --castle stuffs
			90,91,153,238,316,240, --bowser bosses
			106,216,107,108,280, --smbs enemies
			203,--[[204,]]140,214,215,--smb2 enemies
			139,152,189,190, --flying beetles
			--[[143,]]314,144,223, --moles
			220, 243, 244,251, 245, 294,295, --mario maker enemies
			
			313, --super size
			},
		{name = "i/o objects", textkey = "entity category i/o objects",
			275,210,271,270,291,200,199,276,277,201,205},
		{name = "gates", textkey = "entity category gates",
			30,74, --not really logic gates
			84,274,273,186,272,185,206},
		{name = "portal elements", textkey = "entity category portal elements",
			20,165,222, --cubes
			40,267,268, 68,--[[69,]] --buttons
			28,--[[29,]] --doors
			--[[26,]]27,--[[311,]] --emancipation and laserfield
			36,--[[37,38,39,]] 52,--[[53,54,55,]] 56,--[[57,58,59,]] --lasers
			43,44,45,46,47,48, --powerline
			49,--[50,51,]] --faithplate
			67, 61,--[[62,63, 64,65,66, 71,72,73, 181,182,183, 225,226,227,]] --dispensers
			85,--[[86,87,88,]] --gel
			166,--[[167,168,169,]] 170,--[[171,172,173,]] --energy launcher
			174,--[[175, 176,177,]] 194, --turrets
			195, --glados
			196,
			197,198, --portals
			231,--[[229,230,232]] --funnels
			310,--pneumatic tube (just clearpipe but shhh)
		},
		{name = "custom enemies", textkey = "entity category custom enemies", customEnemies = true,
		},
	}

	local namespacing = 10
	local ly = 0 --listy
	for list = 1, #entitiesform do
		ly = ly + namespacing
		entitiesform[list].y = ly
		entitiesform[list].h = 17*(math.ceil(#entitiesform[list]/22))
		ly = ly + entitiesform[list].h
	end
					
	--check if entities are missing because i'm stupid
	--[[local entitycheck = {}
	for i = 1, entitiescount do
		entitycheck[i] = 0 --false
	end
	for j, form in pairs(entitiesform) do
		for i = 1, #form do
			entitycheck[form[i] ] = entitycheck[form[i] ] + 1-- = true
		end
	end
	for j, w in pairs(entitycheck) do
		local s = w
		if s == 0 then
			s = "false"
		else
			s = "true " .. s
		end
		print(j .. " - " .. s)
	end]]
	
	--sledge bro shock
	shockimg = love.graphics.newImage("graphics/" .. graphicspack .. "/shock.png")
	shockquad = {}
	shockquad[1] = love.graphics.newQuad(0, 0, 4, 25, 8, 25)
	shockquad[2] = love.graphics.newQuad(4, 0, 4, 25, 8, 25)

	--if lights out mode isn't supported on device
	mariolightimg = love.graphics.newImage("graphics/" .. graphicspack .. "/mariolight.png")
	
	calendarimg = love.graphics.newImage("graphics/" .. graphicspack .. "/calendar.png")
	
	--menut tips
	menutips = {"resize the game window by changing the scale to 'resizable' in the options!",
			"download dlc mappacks by going to the dlc tab in the mappack menu!",
			"is there a problem with the mod? tell me at the stabyourself.net forums!",
			"there are currently about " .. math.floor(entitiescount-100) .. " new entities in this mod! try them out!",
			--"change your mappack folder to 'alesans_entities/mappacks' in the options to prevent crashes when you use unmodded mari0!",
			"lock your mouse with f12!",
			"display fps with f11!",
			"experienced an error? post your error found in 'mari0/alesans_entities/crashes' at the stabyourself.net forums!",
			"you can access the mari0 folder easily by pressing 'm' in the mappack selection menu!",
			"try out the dlc mappacks!",
			"try out today's daily challenge by going to the mappack selection menu and going to the 'daily challenge' tab!",
			"finish the super mario bros. mappack to unlock something special!",
			"turn on assist mode in the editor by pressing the +/equal sign key!",
			"play with friends online! press the left key to start!",
			"enter fullscreen with alt and enter.",
			"change your character in the settings!",
			"add more playable characters in the 'mari0/alesans_entities/characters' folder."}
	disabletips = false

	------------------------------
	------------QUADS-------------
	------------------------------
	numberglyphs = "012458"
	font2quads = {}
	for i = 1, 6 do
		font2quads[string.sub(numberglyphs, i, i)] = love.graphics.newQuad((i-1)*4, 0, 4, 8, 32, 8)
	end

	directionsimg = love.graphics.newImage("graphics/GUI/directions.png")
	local directionquadnames = {"hor", "ver", "left", "up", "right", "down", "cw", "ccw", "left up", "right up", "left down", "right down"}
	directionsquad = {}
	for x = 1, #directionquadnames do
		directionsquad[directionquadnames[x]] = love.graphics.newQuad((x-1)*7, 0, 7, 7, #directionquadnames*7, 7)
	end

	pathmarkerquad = {
		love.graphics.newQuad(0, 0, 16, 16, 64, 48),
		love.graphics.newQuad(16, 0, 16, 16, 64, 48),
		love.graphics.newQuad(0, 16, 32, 16, 64, 48),
		love.graphics.newQuad(0, 32, 32, 16, 64, 48),
		love.graphics.newQuad(32, 16, 32, 32, 64, 48),
	}
	trackmarkerquad = {
		love.graphics.newQuad(0, 0, 16, 16, 64, 16),
		love.graphics.newQuad(16, 0, 16, 16, 64, 16),
		love.graphics.newQuad(32, 0, 16, 16, 64, 16),
		love.graphics.newQuad(48, 0, 16, 16, 64, 16),
	}
	
	linktoolpointerimg = love.graphics.newImage("graphics/GUI/linktoolpointer.png")

	local pipedirs = {"up", "left", "down", "right", "default", ""}
	pipesimg = love.graphics.newImage("graphics/GUI/pipes.png")
	pipesquad = {}
	for y = 1, 4 do
		pipesquad[y] = {}
		for x = 1, 6 do
			pipesquad[y][pipedirs[x]] = love.graphics.newQuad((x-1)*16, (y-1)*16, 16, 16, 96, 64)
		end
	end
	
	loadquads(true)

	--portals
	portalquad = {}
	for i = 0, 7 do
		portalquad[i] = love.graphics.newQuad(0, i*4, 32, 4, 32, 28)
	end
	
	--portals
	portal1quad = {}
	for i = 0, 7 do
		portal1quad[i] = love.graphics.newQuad(0, i*4, 32, 4, 64, 32)
	end
	
	portal2quad = {}
	for i = 0, 7 do
		portal2quad[i] = love.graphics.newQuad(32, i*4, 32, 4, 64, 32)
	end
	
	--Portal props
	pushbuttonquad = {}
	for y = 1, 4 do
		pushbuttonquad[y] = {}
		for x = 1, 2 do
			pushbuttonquad[y][x] = love.graphics.newQuad(16*(x-1), 16*(y-1), 16, 16, 32, 64)
		end
	end
	buttonquad = {}
	for y = 1, 4 do
		buttonquad[y] = {}
		for i = 1, 3 do
			buttonquad[y][i] = {}
			for x = 1, 2 do
				buttonquad[y][i][x] = love.graphics.newQuad(64*(i-1)+32*(x-1), 5*(y-1), 32, 5, 192, 20)
			end
		end
	end
	
	wallindicatorquad = {}
	for y = 1, 4 do
		wallindicatorquad[y] = {love.graphics.newQuad(0, 16*(y-1), 16, 16, 32, 64), love.graphics.newQuad(16, 16*(y-1), 16, 16, 32, 64)}
	end

	walltimerquad = {}
	for y = 1, 4 do
		walltimerquad[y] = {}
		for i = 1, 10 do
			walltimerquad[y][i] = love.graphics.newQuad((i-1)*16, (y-1)*16, 16, 16, 160, 64)
		end
	end

	excursionquad = {}
	for x = 1, 8 do
		excursionquad[x] = love.graphics.newQuad((x-1)*8, 0, 8, 32, 64, 32)
	end

	gelquad = {love.graphics.newQuad(0, 0, 12, 12, 36, 12), love.graphics.newQuad(12, 0, 12, 12, 36, 12), love.graphics.newQuad(24, 0, 12, 12, 36, 12)}
	
	--ground lights
	groundlightquad = {}
	for s = 1, 4 do
		groundlightquad[s] = {}
		for x = 1, 6 do
			groundlightquad[s][x] = {}
			for y = 1, 2 do
				groundlightquad[s][x][y] = love.graphics.newQuad((x-1)*16, (s-1)*32+(y-1)*16, 16, 16, 96, 128)
			end
		end
	end

	--turrets
	turretquad = {}
	for x = 1, 2 do
		turretquad[x] = love.graphics.newQuad((x-1)*12, 0, 12, 14, 24, 14)
	end

	--cube dispenser
	cubedispenserquad = {}
	for y = 1, 4 do
		cubedispenserquad[y] = love.graphics.newQuad(0, (y-1)*32, 32, 32, 32, 128)
	end

	--gel dispensers
	geldispenserquad = {}
	for y = 1, 4 do
		geldispenserquad[y] = {}
		for x = 1, 5 do
			geldispenserquad[y][x] = love.graphics.newQuad((x-1)*32, (y-1)*32, 32, 32, 160, 128)
		end
	end
	
	--faithplate
	faithplatequad = {}
	for y = 1, 4 do
		faithplatequad[y] = love.graphics.newQuad(0, (y-1)*16, 32, 16, 32, 32)
	end

	--laserdetector
	laserdetectorquad = {}
	for x = 1, 2 do
		laserdetectorquad[x] = love.graphics.newQuad((x-1)*16, 0, 16, 16, 32, 16)
	end

	--emanceside
	emancesidequad = {}
	for y = 1, 4 do
		emancesidequad[y] = {}
		for x = 1, 2 do
			emancesidequad[y][x] = love.graphics.newQuad((x-1)*5, (y-1)*8, 5, 8, 10, 32)
		end
	end

	--ice
	icequad = {}
	for i = 1, 9 do
		icequad[i] = love.graphics.newQuad((((i-1)%3))*8, math.floor(i/3-.1)*8, 8, 8, 24, 24)
	end
	
	bunnyearsimg = love.graphics.newImage("graphics/" .. graphicspack .. "/bunnyears.png")
	bunnyearsquad = {}
	for x = 1, 3 do
		bunnyearsquad[x] = love.graphics.newQuad((x-1)*15, 0, 15, 7, 30, 7)
	end
	
	capeimg = love.graphics.newImage("graphics/" .. graphicspack .. "/cape.png")
	capequad = {}
	for x = 1, 19 do
		capequad[x] = love.graphics.newQuad((x-1)*16, 0, 16, 34, 304, 34)
	end
	
	--eh
	rainboomquad = {}
	for x = 1, 7 do
		for y = 1, 7 do
			rainboomquad[x+(y-1)*7] = love.graphics.newQuad((x-1)*204, (y-1)*182, 204, 182, 1428, 1274)
		end
	end
	
	--magic!
	magicimg = love.graphics.newImage("graphics/magic.png")
	magicquad = {}
	for x = 1, 6 do
		magicquad[x] = love.graphics.newQuad((x-1)*9, 0, 9, 9, 54, 9)
	end

	--GUI
	quickmenuarrowimg = love.graphics.newImage("graphics/GUI/quickmenuarrow.png")
	
	customimagebackimg = love.graphics.newImage("graphics/GUI/customimageback.png")
	tilepropertiesimg = love.graphics.newImage("graphics/tileproperties.png")
	
	mappackonlineiconquad = {}
	mappackonlineiconquad[1] = love.graphics.newQuad(0, 0, 50, 50, 64, 64)
	mappackonlineiconquad[2] = love.graphics.newQuad(50, 0, 14, 14, 64, 64)
	mappackonlineiconquad[3] = love.graphics.newQuad(50, 14, 14, 14, 64, 64)
	mappackonlineiconquad[4] = love.graphics.newQuad(50, 14*2, 14, 14, 64, 64)
	mappackonlineiconquad[5] = love.graphics.newQuad(50, 14*3, 14, 14, 64, 64)
	mappackonlineiconquad[6] = love.graphics.newQuad(0, 50, 14, 14, 64, 64)
	mappackonlineiconquad[7] = love.graphics.newQuad(14, 50, 14, 14, 64, 64)
	
	hudclockquad = {}
	hudclockquad[false] = love.graphics.newQuad(0, 0, 10, 9, 10, 18)
	hudclockquad[true] = love.graphics.newQuad(0, 9, 10, 9, 10, 18) --outline
	
	--Portal FX

	portalgunimg = love.graphics.newImage("graphics/" .. graphicspack .. "/portalgun.png")
	portalparticleimg = love.graphics.newImage("graphics/" .. graphicspack .. "/portalparticle.png")
	portalcrosshairimg = love.graphics.newImage("graphics/" .. graphicspack .. "/portalcrosshair.png")
	portaldotimg = love.graphics.newImage("graphics/" .. graphicspack .. "/portaldot.png")
	portalprojectileimg = love.graphics.newImage("graphics/" .. graphicspack .. "/portalprojectile.png")
	portalprojectileparticleimg = love.graphics.newImage("graphics/" .. graphicspack .. "/portalprojectileparticle.png")
	
	--Menu shit
	huebarimg = love.graphics.newImage("graphics/GUI/huebar.png")
	huebarmarkerimg = love.graphics.newImage("graphics/GUI/huebarmarker.png")
	
	laserfieldimg = love.graphics.newImage("graphics/" .. graphicspack .. "/laserfield.png")

	gradientimg = love.graphics.newImage("graphics/gradient.png");gradientimg:setFilter("linear", "linear")

	rainboomimg = love.graphics.newImage("graphics/rainboom.png")
	
	--sprites
	customsprites = false
	loadcustomsprites(true)
	
	--Ripping off
	minecraftbreakimg = love.graphics.newImage("graphics/Minecraft/blockbreak.png")
	minecraftbreakquad = {}
	for i = 1, 10 do
		minecraftbreakquad[i] = love.graphics.newQuad((i-1)*16, 0, 16, 16, 160, 16)
	end
	minecraftgui = love.graphics.newImage("graphics/Minecraft/gui.png")
	minecraftselected = love.graphics.newImage("graphics/Minecraft/selected.png")
	minecraftpickaxeimg = love.graphics.newImage("graphics/Minecraft/pickaxe.png")
	minecraftpickaxequad = {}
	for y = 1, 5 do
		minecraftpickaxequad[y] = love.graphics.newQuad(0, (y-1)*20, 20, 20, 20, 100)
	end
	
	print("done loading all quads!")
	
	--AUDIO--
	--sounds
	jumpsound = newsound("jump")
	jumpbigsound = newsound("jumpbig")
	jumptinysound = newsound("jumptiny")
	stompsound = newsound("stomp")
	shotsound = newsound("shot")
	errorsound = newsound("error")
	blockhitsound = newsound("blockhit")
	blockbreaksound = newsound("blockbreak")
	coinsound = newsound("coin")
	pipesound = newsound("pipe")
	boomsound = newsound("boom")
	mushroomappearsound = newsound("mushroomappear")
	mushroomeatsound = newsound("mushroomeat")
	shrinksound = newsound("shrink")
	deathsound = newsound("death")
	deathstingsound = newsound("deathsting")
	dclosesound = newsound("dclose")
	dclose2sound = newsound("dclose2")
	gameoversound = newsound("gameover")
	fireballsound = newsound("fireball")
	meltsound = newsound("melt")
	freezesound = newsound("freeze")
	iceballsound = newsound("iceball")
	iceballhitsound = newsound("iceballhit")
	iceblockbreaksound = newsound("iceblockbreak")
	oneupsound = newsound("oneup")
	levelendsound = newsound("levelend")
	dcwinsound = newsound("dcwin")
	dcwin2sound = newsound("dcwin2")
	castleendsound = newsound("castleend")
	scoreringsound = newsound("scorering", "static", true)
	intermissionsound = newsound("intermission", "stream", false)
	firesound = newsound("fire")
	bridgebreaksound = newsound("bridgebreak")
	bowserfallsound = newsound("bowserfall")
	vinesound = newsound("vine")
	swimsound = newsound("swim")
	rainboomsound = newsound("rainboom")
	konamisound = newsound("konami")
	pausesound = newsound("pause")
	bulletbillsound = newsound("bulletbill")
	dialogsound = newsound("dialog")
	beepsound = newsound("beep")
	countdownbeepsound = newsound("countdownbeep")
	countdowngosound = newsound("countdowngo")
	iciclesound = newsound("icicle")
	thwompsound = newsound("thwomp")
	boomerangsound = newsound("boomerang")
	raccoonswingsound = newsound("raccoonswing")
	raccoonplanesound = newsound("raccoonplane", "static", true)
	skidsound = newsound("skid")
	turretshotsound = newsound("turretshot")
	windsound = newsound("wind", "static", true)
	suitsound = newsound("suit")
	magicsound = newsound("magic")
	koopalingendsound = newsound("koopalingend")
	bowserendsound = newsound("bowserend")
	dooropensound = newsound("dooropen")
	doorclosesound = newsound("doorclose")
	keysound = newsound("key")
	keyopensound = newsound("keyopen")
	heelsound = newsound("heel")
	weirdmushroomsound = newsound("weirdmushroom")
	jumpskinnysound = newsound("jumpskinny")
	energybouncesound = newsound("energybounce")
	shufflesound = newsound("shuffle", "static", true)
	grabsound = newsound("grab")
	throwsound = newsound("throw")
	switchsound = newsound("switch")
	iciclefallsound = newsound("iciclefall")
	helmetsound = newsound("helmet")
	helmetspikesound = newsound("helmetspike")
	helmethitsound = newsound("helmethit")
	helmetremovesound = newsound("helmetremove")
	drybonesshellsound = newsound("drybonesshell")
	propellersound = newsound("propeller")
	clearpipesound = newsound("clearpipe")
	checkpointsound = newsound("checkpoint")
	powblocksound = newsound("powblock")
	cannonfastsound = newsound("cannonfast")
	bumperhitsound = newsound("bumperhit")
	bumperjumpsound = newsound("bumperjump")
	stompbigsound = newsound("stompbig")
	thwompbigsound = newsound("thwompbig")
	superballsound = newsound("superball")
	superballeatsound = newsound("superballeat")
	capeflysound = newsound("capefly")
	mushroombigeatsound = newsound("mushroombigeat")
	groundpoundsound = newsound("groundpound")
	sausagesound = newsound("totaka")--this is for um, the sausage entity.
	--i don't like this but i KNOW someone is going to complain about sounds if i don't do this
	collectable1sound = newsound("collectable1")
	collectable2sound = newsound("collectable2")
	collectable3sound = newsound("collectable3")
	collectable4sound = newsound("collectable4")
	collectable5sound = newsound("collectable5")
	collectable6sound = newsound("collectable6")
	collectable7sound = newsound("collectable7")
	collectable8sound = newsound("collectable8")
	collectable9sound = newsound("collectable9")
	collectable10sound = newsound("collectable10")

	glados1sound = newsound("glados1", "stream", false)
	glados2sound = newsound("glados2")

	portal1opensound = newsound("portal1open", "static", nil, 0.3)
	portal2opensound = newsound("portal2open", "static", nil, 0.3)
	portalentersound = newsound("portalenter", "static", nil, 0.3)
	portalfizzlesound = newsound("portalfizzle", "static", nil, 0.3)

	lowtimesound = newsound("lowtime")
	music:loadspecial("pbutton", "sounds/pbutton.ogg") --sets pbuttonsound (with its -fast and -intro versions)
	music:loadspecial("megamushroom", "sounds/megamushroom.ogg") --sets megamushroomsound (with its -fast and -intro versions)
	music:loadspecial("swimwing", "sounds/swimwing.ogg") --the swimwing theme (with its -fast and -intro versions), if it's there
	music:loadspecial("dkhammer", "sounds/dkhammer.ogg") --the dk hammer theme (with its -fast and -intro versions), if it's there

	dkhammerhitsound = newsound("dkhammerhit")
	
	updatesoundlist = function()
		soundlist = {jumpsound, jumpbigsound, stompsound, shotsound, errorsound, blockhitsound, blockbreaksound, coinsound, pipesound, boomsound, mushroomappearsound, mushroomeatsound, shrinksound, deathsound, deathstingsound, gameoversound, turretshotsound, oneupsound, levelendsound, castleendsound, scoreringsound, intermissionsound, firesound, fireballsound, meltsound, freezesound, iceballsound, iceballhitsound, iceblockbreaksound, bridgebreaksound, bowserfallsound, vinesound, swimsound, rainboomsound,  portal1opensound, portal2opensound, portalentersound, portalfizzlesound, lowtimesound, pausesound, dialogsound, beepsound, bulletbillsound, iciclesound, thwompsound, boomerangsound, raccoonswingsound, raccoonplanesound, skidsound, jumptinysound, windsound, suitsound, magicsound, koopalingendsound, bowserendsound, dooropensound, doorclosesound, keysound, keyopensound, weirdmushroomsound, jumpskinnysound, energybouncesound, shufflesound, grabsound, throwsound, collectable1sound, collectable2sound, collectable3sound, collectable4sound, collectable5sound, collectable6sound, collectable7sound,  collectable8sound, collectable9sound, collectable10sound, switchsound, iciclefallsound, helmetsound, helmetspikesound, helmethitsound, helmetremovesound, drybonesshellsound, propellersound, clearpipesound, pbuttonsound, megamushroomsound, swimwingsound, dkhammersound, stompbigsound, thwompbigsound, superballeatsound, superballsound, capeflysound, mushroombigeatsound, bumperhitsound, bumperjumpsound, cannonfastsound, powblocksound, checkpointsound, groundpoundsound, glados1sound, glados2sound, dkhammerhitsound}
		soundliststring = {"jump", "jumpbig", "stomp", "shot", "error", "blockhit", "blockbreak", "coin", "pipe", "boom", "mushroomappear", "mushroomeat", "shrink", "death", "deathsting", "gameover", "turretshot", "oneup", "levelend", "castleend", "scorering", "intermission", "fire", "fireball", "melt", "freeze", "iceball", "iceballhit", "iceblockbreak", "bridgebreak", "bowserfall", "vine", "swim", "rainboom", "portal1open", "portal2open", "portalenter", "portalfizzle", "lowtime", "pause", "dialog", "beep", "bulletbill", "icicle", "thwomp", "boomerang", "raccoonswing", "raccoonplane", "skid", "jumptiny", "wind", "suit", "magic", "koopalingend", "bowserend", "dooropen", "doorclose", "key", "keyopen", "weirdmushroom", "jumpskinny", "energybounce", "shuffle", "grab", "throw", "collectable1","collectable2","collectable3","collectable4","collectable5","collectable6","collectable7","collectable8", "collectable9", "collectable10", "switch", "iciclefall", "helmet", "helmetspike", "helmethit", "helmetremove", "drybonesshell", "propeller", "clearpipe", "pbutton", "megamushroom", "swimwing", "dkhammer", "stompbig", "thwompbig", "superballeat", "superball", "capefly", "mushroombigeat", "bumperhit", "bumperjump", "cannonfast", "powblock", "checkpoint", "groundpound", "glados1", "glados2", "dkhammerhit"}
		local temptable = {} --sort the sounds

		for i, t in pairs(soundlist) do
			table.insert(temptable, {t, soundliststring[i]})
		end

		table.sort(temptable, function(a, b) return a[2] < b[2] end)

		for i, t in pairs(temptable) do
			soundlist[i] = t[1]
			soundliststring[i] = t[2]
		end
	end
	updatesoundlist()
	introsoundpaths = {}

	for i, path in ipairs(getFilesRecursive("sounds/intro", "ogg", false)) do
		introsoundpaths[i] = path:gsub("^sounds/", "")
	end
	
	print("done loading all " .. #soundlist .. " sounds!")
	
	musici = 2
	
	shaders:init()
	shaders:set(1, shaderlist[currentshaderi1])
	shaders:set(2, shaderlist[currentshaderi2])
	
	--[[for i, v in pairs(dlclist) do
		delete_mappack(v)
	end]]

	local hatschanged = false
	for i = 1, #mariocharacter do
		if mariocharacter[i] then
			setcustomplayer(mariocharacter[i], i, "initial")
			local character = characters.data[mariocharacter[i]]
			if character and not character.hats and (not mariohats[i] or #mariohats[i] > 0) then
				mariohats[i] = {}
				hatschanged = true
			end
		end
	end
	if hatschanged then
		saveconfig()
	end

	--mouse cursors
	if (not android) and (not androidsafe) then  --love2d android is dogwater, windows better
		mousecursor_hand = love.mouse.getSystemCursor("hand")
		mousecursor_sizewe = love.mouse.getSystemCursor("sizewe")
	end

	--android buttons
	if android then
		require "android"
		androidLoad()
	end

	--Set Language
	if CurrentLanguage and CurrentLanguage ~= "english" then
		set_language(CurrentLanguage)
	end

	intro_load()
	disablecheats()

	--loading overlays hand their work to the background from now on (see overlaytask.lua)
	overlaytask_install()
	accessibility_install()
end

function love.update(dt)
	tabicons.update() --a tab chosen by dragging along a tab bar
	if music then
		music:update()
	end
	dt = math.min(0.01666667, dt)
	guielement_keyrepeat_update(dt)

	--axes and hats bound to button controls press and release them like buttons
	joystickvirtualbuttons_update()
	
	--speed
	if speed ~= speedtarget then
		if speed > speedtarget then
			speed = math.max(speedtarget, lerp(speed, speedtarget, dt*5))
		elseif speed < speedtarget then
			speed = math.min(speedtarget, lerp(speed, speedtarget, dt*5))
		end
		
		if math.abs(speed-speedtarget) < 0.02 then
			speed = speedtarget
		end
		
		if speed > 0 then
			for i, v in pairs(soundlist) do
				v:setPitch( speed )
			end
			music.pitch = speed
			love.audio.setVolume(volume)
		else
			love.audio.setVolume(0)
		end
	end
	
	dt = dt * speed
	gdt = dt
	warptransition_update(dt)

	if frameadvance == 1 then
		return
	end
	
	--netplay_update(dt)
	if CLIENT then
		client_update(dt)
	elseif SERVER then
		server_update(dt)
	end
	keyprompt_update()
	
	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "lobby" or gamestate == "options" or gamestate == "utils" then
		menu_update(dt)
	elseif gamestate == "levelscreen" or gamestate == "gameover" or gamestate == "sublevelscreen" or gamestate == "mappackfinished" or gamestate == "dclevelscreen" or gamestate == "minigamelevelscreen" then
		levelscreen_update(dt)
	elseif gamestate == "game" then
		game_update(dt)	
	elseif gamestate == "intro" then
		intro_update(dt)
	elseif gamestate == "filebrowser" then
		filebrowser_update(dt)
	end
	
	for i, v in pairs(guielements) do
		v:update(dt)
	end

	if android then
		androidUpdate(dt)
	end
	
	overlayanim_update(dt)
	notice.update(dt)

	if jsonerrorwindow.opened then
		jsonerrorwindow:update(dt)
	end
end

function love.draw(donotupdate, snapshotting)
	--a loading overlay wants its frozen picture (see overlaytask.lua): the game, drawn once more without shaders
	if overlaycapturepending and not overlaycapturestarted then
		overlaytask_capture(donotupdate)
	end
	if resizable or android then
		if letterboxfullscreen and (shaders.passes[1].on or shaders.passes[2].on) then
			love.graphics.setColor(0, 0, 0)
			love.graphics.rectangle("fill", 0, 0, winwidth, winheight)
		end
		love.graphics.setCanvas({canvas, stencil=true})
		love.graphics.clear()
		lovedraw(donotupdate, snapshotting)
		love.graphics.setCanvas()
		local shaderson = shaders.passes[1].on or shaders.passes[2].on
		if letterboxfullscreen then
			--with shaders on, the game was already put on the window by the shaders, so the canvas only holds what
			--lovedraw drew after them (the warp fade and status overlays with fadeavoidantshaders): it goes on top
			if shaderson then
				love.graphics.setBlendMode("alpha", "premultiplied")
			else
				love.graphics.setColor(0, 0, 0)
				love.graphics.rectangle("fill", 0, 0, winwidth, winheight)
			end
			local cw, ch = canvas:getWidth(), canvas:getHeight()--current size
			local tw, th = winwidth, winheight--target size
			local s
			if cw/tw > ch/th then s = tw/cw
			else s = th/ch end
			love.graphics.setColor(255, 255, 255)
			love.graphics.draw(canvas, winwidth/2, winheight/2, 0, s, s, cw/2, ch/2)
			if shaderson then
				love.graphics.setBlendMode("alpha")
			end
		else
			love.graphics.setColor(255, 255, 255)
			if shaderson then
				love.graphics.setBlendMode("alpha", "premultiplied")
			end
			love.graphics.draw(canvas, 0, 0, 0, winwidth/(width*16*scale), winheight/(224*scale))
			if shaderson then
				love.graphics.setBlendMode("alpha")
			end
		end

		if android and not androidLowRes then
			androidDraw()
		end
	elseif guiglass and guiglass.wantscanvas() then
		--the liquid glass GUI reads what's behind each element, and the window itself can't be read back,
		--so the frame is drawn into a canvas first and then put on the window
		local ww, wh = love.graphics.getDimensions()
		if not glassrootcanvas or glassrootcanvas:getWidth() ~= ww or glassrootcanvas:getHeight() ~= wh then
			glassrootcanvas = love.graphics.newCanvas(ww, wh)
			glassrootcanvas:setFilter("nearest", "nearest")
		end
		love.graphics.setCanvas({glassrootcanvas, stencil=true})
		love.graphics.clear(love.graphics.getBackgroundColor())
		glassrootactive = true
		lovedraw(donotupdate, snapshotting)
		glassrootactive = false
		love.graphics.setCanvas()
		love.graphics.push("all")
		love.graphics.origin()
		love.graphics.setScissor()
		love.graphics.setShader()
		love.graphics.setBlendMode("replace", "premultiplied")
		love.graphics.setColor(255, 255, 255)
		love.graphics.draw(glassrootcanvas, 0, 0)
		love.graphics.pop()
	else
		lovedraw(donotupdate, snapshotting)
	end

	if overlayfrozen then
		overlaytask_drawoverlay(overlaytask_statusdraw)
	end
end

local memoryunits = {"B", "KB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"}

local function formatmemoryvalue(kilobytes)
	local value = kilobytes * 1024
	local unitindex = 1
	while value >= 1024 and unitindex < #memoryunits do
		value = value / 1024
		unitindex = unitindex + 1
	end

	local integerdigits = #tostring(math.floor(value))
	local decimalplaces = math.max(0, 4 - integerdigits)
	local formatted = string.format("%." .. decimalplaces .. "f", round(value, decimalplaces)):gsub("(%..-)0+$", "%1"):gsub("%.$", "")
	return formatted .. " " .. memoryunits[unitindex]
end

--the status overlays' text and colours, kept while background work runs (overlaytask): they're worked out live
--every frame normally, but while the work runs they stay exactly as the last frame drawn before it left them
local statuscache = {}

local function statusvalue(key, compute)
	if overlaytask ~= nil and statuscache[key] ~= nil then
		return unpack(statuscache[key])
	end
	local values = {compute()}
	statuscache[key] = values
	return unpack(values)
end

--where each status overlay's text is, top edge in game pixels (they slide in from below the screen)
local function statusoverlayys()
	local stackpad = 8
	local fps_p = overlayanim_progress(overlayanim.fps)
	local memory_p = overlayanim_progress(overlayanim.memory)
	local drawcalls_p = overlayanim_progress(overlayanim.drawcalls)
	local battery_p = overlayanim_progress(overlayanim.battery)
	local time_p = overlayanim_progress(overlayanim.time)
	return {
		fps = lerp(230, 212, fps_p),
		memory = lerp(230, 212 - stackpad*fps_p, memory_p),
		drawcalls = lerp(230, 212 - stackpad*(fps_p+memory_p), drawcalls_p),
		battery = lerp(230, 212, battery_p),
		time = lerp(230, 212 - stackpad*battery_p, time_p),
	}
end

--the top of the highest status overlay on screen, or the bottom of the screen with none (game pixels)
function statusoverlaytop()
	local top = height*16
	for name, y in pairs(statusoverlayys()) do
		if overlayanim[name].timer > 0 then
			top = math.min(top, y)
		end
	end
	return top
end

local function drawstatusoverlays()
	local ys = statusoverlayys()
	--FPS: slides in from the bottom-left corner, below memory and draw calls
	local fps_p = overlayanim_progress(overlayanim.fps)
	local memory_p = overlayanim_progress(overlayanim.memory)
	local drawcalls_p = overlayanim_progress(overlayanim.drawcalls)
	local overlay_stackpad = 8
	if overlayanim.fps.timer > 0 then
		local fpstext, r, g, b = statusvalue("fps", function()
			FPS = love.timer.getFPS()
			GAMETIMER = love.timer.getTime()
			local frameinterval
			if FPS == 0 then
				frameinterval = "INF"
			else
				frameinterval = tostring(round(1000 / FPS, 3))
			end
			local r, g, b
			if FPS < 0 then
				r, g, b = 255, 0, 0
			elseif FPS < 30 then
				local c = hsv_lerp({255, 0, 0}, {255, 255, 0}, FPS / 30)
				r, g, b = c[1], c[2], c[3]
			elseif FPS < 60 then
				local c = hsv_lerp({255, 255, 0}, {0, 255, 0}, (FPS - 30) / 30)
				r, g, b = c[1], c[2], c[3]
			elseif FPS < 144 then
				local rr, gg, bb = rainbow(GAMETIMER)
				local c = hsv_lerp({0, 255, 0}, {rr, gg, bb}, (FPS - 60) / 84)
				r, g, b = c[1], c[2], c[3]
			else
				r, g, b = rainbow(GAMETIMER)
			end
			return "FPS: " .. FPS .. " (" .. frameinterval .. " ms)", r, g, b
		end)
		love.graphics.setColor(r, g, b, 255 * fps_p)
		local fx = lerp(-36, 4, fps_p)
		local fy = ys.fps
		properprintFbackground(fpstext, fx*scale, fy*scale)
	end

	--Memory: stacks above FPS when both are visible
	if overlayanim.memory.timer > 0 then
		local memorytext = statusvalue("memory", function()
			return "Memory: " .. formatmemoryvalue(collectgarbage("count"))
		end)
		local mx = lerp(-48, 4, memory_p)
		local my = ys.memory
		love.graphics.setColor(255, 255, 255, 255 * memory_p)
		properprintFbackground(memorytext, mx*scale, my*scale)
	end

	--Draw calls: stacks above memory and FPS when they're visible
	if overlayanim.drawcalls.timer > 0 then
		local drawcallstext = statusvalue("drawcalls", function()
			return "Draw calls: " .. love.graphics.getStats().drawcalls
		end)
		local dx = lerp(-64, 4, drawcalls_p)
		local dy = ys.drawcalls
		love.graphics.setColor(255, 255, 255, 255 * drawcalls_p)
		properprintFbackground(drawcallstext, dx*scale, dy*scale)
	end

	--Battery: slides in from the bottom-right corner
	local battery_p = overlayanim_progress(overlayanim.battery)
	if overlayanim.battery.timer > 0 then
		local batterytext, r, g, b = statusvalue("battery", function()
			local batterytext
			local state, percent = love.system.getPowerInfo()
			local r, g, b = 255, 255, 255

			if state ~= "nobattery" and percent then
				if percent <= 50 then
					local c = hsv_lerp({255, 0, 0}, {255, 255, 0}, percent / 50)
					r, g, b = c[1], c[2], c[3]
				else
					local c = hsv_lerp({255, 255, 0}, {0, 255, 0}, (percent - 50) / 50)
					r, g, b = c[1], c[2], c[3]
				end
			end

			if percent then
				batterytext = ("Battery: %d%%"):format(percent)
			elseif state == "nobattery" then
				batterytext = "Battery: AC power"
			else
				batterytext = "Battery: unavailable"
			end

			return batterytext, r, g, b
		end)

		love.graphics.setColor(r, g, b, 255 * battery_p)
		local bx = lerp((width+3)*16, overlay_stackpad*(2 * width - utf8.len(batterytext) - 1), battery_p)
		local by = ys.battery
		properprintFbackground(batterytext, bx*scale, by*scale)
	end

	--Time: slides in from the bottom-right corner (stacks above battery when both are visible)
	local time_p = overlayanim_progress(overlayanim.time)
	if overlayanim.time.timer > 0 then
		local time, cr, cg, cb = statusvalue("time", function()
			local sky_colors = {
				{35, 45, 100},     -- 00:00  Deep blue
				{70, 80, 160},     -- 03:00  Indigo
				{240, 170, 120},   -- 06:00  Warm dawn
				{100, 190, 235},   -- 09:00  Light blue
				{60, 180, 220},    -- 12:00  Cyan blue
				{90, 150, 220},    -- 15:00  Afternoon blue
				{235, 125, 75},    -- 18:00  Orange sunset
				{100, 55, 130},    -- 21:00  Purple dusk
			}

			local time = ("Time: %s"):format(os.date("%H:%M:%S"))
			local time2 = os.date("*t")
			local hours = time2.hour + (time2.min / 60) + (time2.sec / 3600)
			local position = hours / 3
			local index1 = math.floor(position) + 1
			local index2 = index1 + 1

			if index2 > #sky_colors then
				index2 = 1
			end

			local step = position - math.floor(position)
			local c = hsv_lerp(sky_colors[index1], sky_colors[index2], step)
			return time, c[1], c[2], c[3]
		end)
		love.graphics.setColor(cr, cg, cb, 255 * time_p)

		local tx = lerp(width*16 + 48, width*16 - utf8.len(time)*8 - 8, time_p)
		local ty = ys.time
		properprintFbackground(time, tx*scale, ty*scale)
	end
	love.graphics.setColor(255, 255, 255, 255)
end

--with fadeavoidantshaders: the status overlays are drawn after the warp fade, and they still get the shaders. They go
--through the passes on a layer of their own with their transparency kept (shaders:drawthrough), over the fade
local function drawstatusoverlaysshaded()
	if shaders.curcanvas then
		shaders:drawthrough(drawstatusoverlays)
	else
		drawstatusoverlays()
	end
end

--a shader pass leaves the window as the draw target, so what's drawn after shaders:postdraw would land on it unscaled
--(and the status overlays and the vignette would sit in the wrong place in a resized window). It's drawn on the game's
--canvas instead, which love.draw puts on the window the same way it does without shaders
local function drawaftershaders()
	if shaders.curcanvas and (resizable or android) and canvas then
		love.graphics.setCanvas({canvas, stencil=true})
		love.graphics.clear(0, 0, 0, 0)
	end
end

function lovedraw(donotupdate, snapshotting)
	if gamestate == "intro" and intro_isloading() then
		love.graphics.clear(0, 0, 0)
		return
	end

	--background work is running: the frozen picture with the overlay, never the half-loaded game
	--the status overlays are drawn over the frozen picture, under the overlay's dimming and text
	local statusunderoverlay = nil
	if not snapshotting then
		statusunderoverlay = drawstatusoverlays
	end
	shaders:predraw()
	if overlaytask_draw() then
		overlaytask_statusdraw = statusunderoverlay
		shaders:postdraw()
		--the warp fade goes over the shaded frozen picture, as it does over the live game
		if overlayfadesnapshot then
			drawaftershaders()
			overlaytask_drawfade()
		end
		love.graphics.setColor(255, 255, 255)
		return
	end
	
	if resizable then
		love.graphics.setColor(love.graphics.getBackgroundColor())
		love.graphics.rectangle("fill", 0, 0, width*16*scale, height*16*scale)
	end
	love.graphics.setColor(255, 255, 255)
	if not donotupdate then
		love.graphics.push()
	end
	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "lobby" or gamestate == "options" then
		menu_draw()
	elseif gamestate == "levelscreen" or gamestate == "gameover" or gamestate == "mappackfinished" or gamestate == "dclevelscreen" or gamestate == "minigamelevelscreen" then
		levelscreen_draw()
	elseif gamestate == "game" then
		game_draw()
	elseif gamestate == "intro" then
		intro_draw()
	elseif gamestate == "filebrowser" then
		filebrowser_draw()
	end
	if not donotupdate then
		love.graphics.pop()
	end
	
	if not FadeAvoidantShaders then
		warptransition_draw()
	end
	notice.draw()

	--open dropdowns always sit above the rest of the game
	guielement.drawopendropdowns()

	if jsonerrorwindow.opened then
		jsonerrorwindow:draw()
	end

	if android and androidLowRes then
		androidDraw()
	end
	
	--the status overlays are drawn over everything except the loading overlay (its dimming and text), so a warp fade
	--or vignette never covers them. With fadeavoidantshaders the warp fade is drawn after the shaders, so then they
	--wait until after it (unless the loading overlay is being drawn, which has to stay above them)
	local statusafterfade = FadeAvoidantShaders and overlaytext == nil and warptransition_active()
	if not snapshotting and not statusafterfade then
		drawstatusoverlays()
	end
	if overlaytext then
		drawoverlay(overlaytext)
	end
	
	shaders:postdraw()
	if FadeAvoidantShaders then
		drawaftershaders()
		--the snapshot for a loading overlay leaves the fade out: it's taken on its own (overlaytask_capture)
		if not snapshotting then
			warptransition_draw()
		end
		if not snapshotting and statusafterfade then
			drawstatusoverlaysshaded()
		end
	end
	
	if debugconsole and debuginputon then
		love.graphics.setColor(0, 0, 0)
		love.graphics.print(debuginput, 1, 1)
		love.graphics.setColor(255, 255, 255)
		love.graphics.print(debuginput, 2, 2)
	end
	--testing sublevels (i KNOW you'll need this)
	--love.graphics.setColor(255,255,255)
	--properprint("mariosublevel: " .. tostring(mariosublevel) .. "\nprevsublevel: " .. tostring(prevsublevel) .. "\nactualsublevel: " .. tostring(actualsublevel), 2, 2)

	love.graphics.setColor(255, 255, 255)
end

function saveconfig()
	local s = ""
	s = s .. "hatidsversion:2;"
	for page = 1, 4 do
		local controlset = _G[page == 1 and "controls" or "controls" .. page]
		if controlset then
			for i = 1, #controlset do
				s = s .. "playercontrols" .. (page == 1 and "" or page) .. ":" .. i .. ":"
				local count = 0
				for j, binding in pairs(controlset[i]) do
					local c = ""
					for l = 1, #binding do
						c = c .. binding[l]
						if l ~= #binding then
							c = c .. "-"
						end
					end
					s = s .. j .. "-" .. c
					count = count + 1
					s = s .. ","
				end
				s = s:sub(1,-2) .. ";"
			end
		end
	end
	
	if mariocharacter then
		s = s .. "mariocharacter:"
		for i = 1, 4 do
			if mariocharacter[i] then
				s = s .. mariocharacter[i]
			else
				s = s .. "mario"
			end
			if i ~= 4 then
				s = s .. ","
			end
		end
		s = s .. ";"
	end
	
	for i = 1, #mariocolors do
		s = s .. "playercolors:" .. i .. ":"
		for j = 1, #mariocolors[i] do
			for k = 1, 3 do
				mariocolors[i][j][k] = round(mariocolors[i][j][k], 0)
				s = s .. mariocolors[i][j][k]
				if j == #mariocolors[i] and k == 3 then
					s = s .. ";"
				else
					s = s .. ","
				end
			end
		end
	end
	
	for i = 1, #portalhues do
		s = s .. "portalhues:" .. i .. ":"
		s = s .. round(portalhues[i][1], 4) .. "," .. round(portalhues[i][2], 4) .. ";"
	end
	
	for i = 1, #mariohats do
		s = s .. "mariohats:" .. i
		if #mariohats[i] > 0 then
			s = s .. ":"
		end
		for j = 1, #mariohats[i] do
			s = s .. mariohats[i][j]
			if j == #mariohats[i] then
				s = s .. ";"
			else
				s = s .. ","
			end
		end
		
		if #mariohats[i] == 0 then
			s = s .. ";"
		end
	end
	
	if resizable then
		s = s .. "scale:2;"
	else
		s = s .. "scale:" .. scale .. ";"
	end

	s = s .. "joydeadzone:" .. string.format("%.2f", joystickdeadzone) .. ";"
	s = s .. accessibility_saveconfig()

	s = s .. "letterbox:" .. tostring(letterboxfullscreen) .. ";"
	
	s = s .. "shader1:" .. shaderlist[currentshaderi1] .. ";"
	s = s .. "shader2:" .. shaderlist[currentshaderi2] .. ";"
	
	s = s .. "volume:" .. volume .. ";"
	s = s .. "mouseowner:" .. mouseowner .. ";"
	s = s .. "mouseowner2:" .. (mouseowner2 or 0) .. ";"
	s = s .. "mouseowner3:" .. (mouseowner3 or 0) .. ";"
	s = s .. "mouseowner4:" .. (mouseowner4 or 0) .. ";"
	
	if mappackfolder == "alesans_entities/mappacks" then
		s = s .. "modmappacks;"
	end
	
	s = s .. "mappack:" .. mappack .. ";"
	
	if vsync then
		s = s .. "vsync;"
	end
	
	if gamefinished then
		s = s .. "gamefinished;"
	end

	if unlockallworldspersistently then
		s = s .. "unlockallworldspersistently;"
	end
	
	--reached worlds
	for i, v in pairs(reachedworlds) do
		s = s .. "reachedworlds:" .. i .. ":"
		
		local n = math.max(8, #reachedworlds[i])
		
		for j = 1, n do
			if v[j] then
				s = s .. 1
			else
				s = s .. 0
			end
			
			if j == n then
				s = s .. ";"
			else
				s = s .. ","
			end
		end
	end
	
	s = s .. "resizable:" .. tostring(resizable) .. ";"
	if CurrentLanguage then
		s = s .. "language:" .. CurrentLanguage .. ";"
	end
	
	if localnick then
		s = s .. "localnick:" .. localnick .. ";"
	end
	--marked as saved by legendary edition, with the same copy in the backup (see readoptionsfile)
	s = OPTIONS_LE_MARKER .. s
	love.filesystem.write("alesans_entities/options.txt", s)
	love.filesystem.write(OPTIONS_LE_BACKUP, s)
end

--SETTINGS BACKUP
--Mari0 AE and legendary edition share options.txt, and Mari0 AE saving it drops everything it doesn't know (the extra
--keybind pages, the accessibility settings...). So legendary edition starts the file with a marker, and writes the
--same file to a backup Mari0 AE never touches. If options.txt doesn't start with the marker (Mari0 AE saved it last)
--and the backup does (legendary edition saved it), the backup is read instead.
OPTIONS_LE_MARKER = "savedby:mari0_le;"
OPTIONS_LE_BACKUP = "alesans_entities/options_le_backup.txt"
optionsbackuprestored = false --true once the settings came from the backup, until love.load says so and saves

local function savedbylegendary(s)
	return type(s) == "string" and s:sub(1, #OPTIONS_LE_MARKER) == OPTIONS_LE_MARKER
end

--what loadconfig reads: options.txt, or the backup when Mari0 AE saved options.txt last. nil when there's neither
function readoptionsfile()
	local s
	if love.filesystem.getInfo("alesans_entities/options.txt") then
		s = love.filesystem.read("alesans_entities/options.txt")
	elseif love.filesystem.getInfo("options.txt") then
		s = love.filesystem.read("options.txt")
	else
		return nil
	end
	if s and not savedbylegendary(s) and love.filesystem.getInfo(OPTIONS_LE_BACKUP) then
		local backup = love.filesystem.read(OPTIONS_LE_BACKUP)
		if savedbylegendary(backup) then
			optionsbackuprestored = true
			return backup
		end
	end
	return s
end

function loadconfig(nodefaultconfig)
	players = 1
	local hatidsversion = 1
	if not nodefaultconfig then
		defaultconfig()
	end
	
	local s = readoptionsfile() --(or legendary edition's backup of it, see readoptionsfile)
	if not s then
		return
	end

	--mappack folder: options.txt only has "modmappacks" when alesans_entities/mappacks is picked, the same as in
	--Mari0 AE, so a file without it means the mappacks folder. alesans_entities/mappacks is only the default for a
	--first start, with no options.txt yet (see defaultconfig). "modmappacks" is written before "mappack", so the
	--folder is right by the time the selected mappack is checked
	mappackfolder = "mappacks"
	savesfolder = "saves"

	s1 = s:split(";")
	for i = 1, #s1-1 do
		s2 = s1[i]:split(":")
		
		local controlspage = s2[1]:match("^playercontrols(%d*)$")
		if controlspage then
			local page = tonumber(controlspage) or 1
			local controlsetname = page == 1 and "controls" or "controls" .. page
			local controlset = _G[controlsetname]
			local player = tonumber(s2[2])
			if not controlset then
				controlset = {}
				_G[controlsetname] = controlset
			end
			if controlset[player] == nil then
				controlset[player] = {}
			end
			
			s3 = s2[3]:split(",")
			for j = 1, #s3 do
				s4 = s3[j]:split("-")
				controlset[player][s4[1]] = {}
				for k = 2, #s4 do
					if tonumber(s4[k]) ~= nil then
						controlset[player][s4[1]][k-1] = tonumber(s4[k])
					elseif s4[k] == "space" then
						controlset[player][s4[1]][k-1] = " " -- fix imported configs from 1.6
					else
						controlset[player][s4[1]][k-1] = s4[k]
					end
				end
			end
			players = math.max(players, player)
			
		elseif s2[1] == "playercolors" then
			if mariocolors[tonumber(s2[2])] == nil then
				mariocolors[tonumber(s2[2])] = {}
			end
			s3 = s2[3]:split(",")
			mariocolors[tonumber(s2[2])] = {}
			for j = 1, math.floor(#s3/3) do
				table.insert(mariocolors[tonumber(s2[2])], {tonumber(s3[3*(j-1)+1]), tonumber(s3[3*(j-1)+2]), tonumber(s3[3*(j-1)+3])})
			end
			
		elseif s2[1] == "portalhues" then
			if portalhues[tonumber(s2[2])] == nil then
				portalhues[tonumber(s2[2])] = {}
			end
			s3 = s2[3]:split(",")
			portalhues[tonumber(s2[2])] = {tonumber(s3[1]), tonumber(s3[2])}
		
		elseif s2[1] == "mariohats" then
			local playerno = tonumber(s2[2])
			mariohats[playerno] = {}
			
			if s2[3] == "mariohats" then --SAVING WENT WRONG OMG
			
			elseif s2[3] then
				s3 = s2[3]:split(",")
				for i = 1, #s3 do
					local hatno = tonumber(s3[i])
					--[[if hatno > hatcount then
						hatno = hatcount
					end]]
					--hats are limited later
					mariohats[playerno][i] = hatno
				end
			end

		elseif s2[1] == "hatidsversion" then
			hatidsversion = tonumber(s2[2]) or 1
			
		elseif s2[1] == "scale" then
			if not nodefaultconfig and not android then
				scale = tonumber(s2[2])
			end
		elseif accessibility_loadconfigvalue(s2[1], s2[2]) then
			--an accessibility setting (a11y_...)
		elseif s2[1] == "joydeadzone" then
			local value = tonumber(s2[2])
			if value then
				joystickdeadzone = math.max(0, math.min(1, value))
			end
		elseif s2[1] == "letterbox" then
			if s2[2] then
				letterboxfullscreen = (s2[2] == "true")
			else
				letterboxfullscreen = true
			end
		elseif s2[1] == "shader1" then
			for i = 1, #shaderlist do
				if shaderlist[i] == s2[2] then
					currentshaderi1 = i
				end
			end
		elseif s2[1] == "shader2" then
			for i = 1, #shaderlist do
				if shaderlist[i] == s2[2] then
					currentshaderi2 = i
				end
			end
		elseif s2[1] == "volume" then
			volume = tonumber(s2[2])
			love.audio.setVolume( volume )
		elseif s2[1] == "mouseowner" then
			mouseowner = tonumber(s2[2])
		elseif s2[1] == "mouseowner2" then
			mouseowner2 = tonumber(s2[2])
		elseif s2[1] == "mouseowner3" then
			mouseowner3 = tonumber(s2[2])
		elseif s2[1] == "mouseowner4" then
			mouseowner4 = tonumber(s2[2])
		elseif s2[1] == "mappack" then
			if love.filesystem.getInfo(mappackfolder .. "/" .. s2[2] .. "/") then
				mappack = s2[2]
			else
				checkmappack = s2[2]
			end
		elseif s2[1] == "gamefinished" then
			gamefinished = true
		elseif s2[1] == "unlockallworldspersistently" then
			unlockallworldspersistently = true
		elseif s2[1] == "vsync" then
			vsync = true
		elseif s2[1] == "reachedworlds" then
			reachedworlds[s2[2]] = {}
			local s3 = s2[3]:split(",")
			for i = 1, #s3 do
				if tonumber(s3[i]) == 1 then
					reachedworlds[s2[2]][i] = true
				elseif #s3 > 8 then
					reachedworlds[s2[2]][i] = false
				end
			end
		elseif s2[1] == "modmappacks" then
			mappackfolder = "alesans_entities/mappacks"
			savesfolder = "alesans_entities/saves"
		elseif s2[1] == "resizable" then
			if s2[2] then
				resizable = (s2[2] == "true")
			else
				resizable = true
			end
		elseif s2[1] == "language" then
			CurrentLanguage = s2[2]
		elseif s2[1] == "localnick" then
			localnick = s2[2]
		elseif s2[1] == "mariocharacter" then
			local s3 = s2[2]:split(",")
			for i = 1, #s3 do
				if s3[i] == "false" then
					mariocharacter[i] = "mario"
				else
					mariocharacter[i] = s3[i]
				end
			end
		end
	end

	if hatidsversion < 2 then
		-- Old IDs were 34 for poncho and 35 for aviator.
		for playerno, hats in pairs(mariohats) do
			local migratedhats = {}
			for _, hatno in ipairs(hats) do
				if hatno == 35 then
					table.insert(migratedhats, 34)
				elseif hatno ~= 34 then
					table.insert(migratedhats, hatno)
				end
			end
			mariohats[playerno] = migratedhats
		end
		saveconfig()
	end
	
	for i = 1, math.max(4, players) do
		if portalhues[i] then
			portalcolor[i] = {getrainbowcolor(portalhues[i][1]), getrainbowcolor(portalhues[i][2])}
		else
			break
		end
	end
	players = 1
end


function defaultconfig()
	--------------
	-- CONTORLS --
	--------------
	
	-- Joystick stuff:
	-- joy, #, hat, #, direction (r, u, ru, etc)
	-- joy, #, axe, #, pos/neg
	-- joy, #, but, #
	-- Any of them can go on any control: an axis or hat on a button control acts as a button (see joystickvirtualbuttons_update),
	-- and a button or hat on aimx/aimy aims like the axis pushed all the way.
	
	mouseowner = 1
	mouseowner2 = 0
	mouseowner3 = 0
	mouseowner4 = 0
	
	controls = {}
	
	local i = 1
	controlstable = {"left", "right", "up", "down", "run", "jump", "reload", "use", "aimx", "aimy", "portal1", "portal2", "pause"}
	controls[i] = {}
	controls[i]["right"] = {"d"}
	controls[i]["left"] = {"a"}
	controls[i]["down"] = {"s"}
	controls[i]["up"] = {"w"}
	controls[i]["run"] = {"lshift"}
	controls[i]["jump"] = {" "}
	controls[i]["aimx"] = {""} --mouse aiming, so no need
	controls[i]["aimy"] = {""}
	controls[i]["portal1"] = {""}
	controls[i]["portal2"] = {""}
	controls[i]["reload"] = {"r"}
	controls[i]["use"] = {"e"}
	controls[i]["pause"] = {"escape"}
	
	for i = 2, 4 do
		controls[i] = {}
		controls[i]["right"] = {"joy", i-1, "hat", 1, "r"}
		controls[i]["left"] = {"joy", i-1, "hat", 1, "l"}
		controls[i]["down"] = {"joy", i-1, "hat", 1, "d"}
		controls[i]["up"] = {"joy", i-1, "hat", 1, "u"}
		controls[i]["run"] = {"joy", i-1, "but", 3}
		controls[i]["jump"] = {"joy", i-1, "but", 1}
		controls[i]["aimx"] = {"joy", i-1, "axe", 5, "neg"}
		controls[i]["aimy"] = {"joy", i-1, "axe", 4, "neg"}
		controls[i]["portal1"] = {"joy", i-1, "but", 5}
		controls[i]["portal2"] = {"joy", i-1, "but", 6}
		controls[i]["reload"] = {"joy", i-1, "but", 4}
		controls[i]["use"] = {"joy", i-1, "but", 2}
		controls[i]["pause"] = {""}
	end
	for page = 2, 4 do
		local controlset = {}
		_G["controls" .. page] = controlset
		for i = 1, 4 do
			controlset[i] = {}
			for _, name in ipairs(controlstable) do
				controlset[i][name] = {}
			end
		end
	end
	-------------------
	-- PORTAL COLORS --
	-------------------
	
	portalhues = {}
	portalcolor = {}
	for i = 1, 4 do
		local players = 4
		portalhues[i] = {(i-1)*(1/players), (i-1)*(1/players)+0.5/players}
		portalcolor[i] = {getrainbowcolor(portalhues[i][1]), getrainbowcolor(portalhues[i][2])}
	end
	
	--hats.
	mariohats = {}
	for i = 1, 4 do
		mariohats[i] = {1}
	end
	
	------------------
	-- MARIO COLORS --
	------------------
	--1: hat, pants (red)
	--2: shirt, shoes (brown-green)
	--3: skin (yellow-orange)
	
	mariocolors = {}
	mariocolors[1] = {{225,  32,   0}, {136, 112,   0}, {252, 152,  56}}
	mariocolors[2] = {{255, 255, 255}, {  0, 160,   0}, {252, 152,  56}}
	mariocolors[3] = {{  0,   0,   0}, {200,  76,  12}, {252, 188, 176}}
	mariocolors[4] = {{ 32,  56, 236}, {  0, 128, 136}, {252, 152,  56}}
	for i = 5, players do
		mariocolors[i] = mariocolors[math.random(4)]
	end

	mariocharacter = {"mario", "mario", "mario", "mario"}
	
	--options
	if android then
		scale = 1
	else
		scale = 2
	end
	resizable = true
	joystickdeadzone = 0.25 --how far a stick has to move to count (0 to 1, see joystickpastdeadzone), saved as joydeadzone
	accessibility_defaults()
	letterboxfullscreen = true
	volume = 1
	mappack = "smb"
	vsync = false
	mappackfolder = "alesans_entities/mappacks"
	savesfolder = "alesans_entities/saves"
	localnick = false
	modmappacks = true

	reachedworlds = {}
	unlockallworldspersistently = false
end

local function writesuspenddata(path, data)
	local success, message = love.filesystem.createDirectory(savesfolder)
	if not success then
		return false, message
	end

	local temporaryfile = path .. ".tmp"
	local backupfile = path .. ".bak"
	local savepath = love.filesystem.getSaveDirectory() .. "/" .. path
	local backuppath = love.filesystem.getSaveDirectory() .. "/" .. backupfile
	local hadsave = love.filesystem.getInfo(path) ~= nil

	if not hadsave and love.filesystem.getInfo(backupfile) then
		success, message = os.rename(backuppath, savepath)
		if not success then
			return false, message
		end
		hadsave = true
	end

	success, message = love.filesystem.write(temporaryfile, data)
	if not success then
		return false, message
	end

	local written, readmessage = love.filesystem.read(temporaryfile)
	if not written then
		love.filesystem.remove(temporaryfile)
		return false, readmessage
	end
	if written ~= data then
		love.filesystem.remove(temporaryfile)
		return false, "The temporary save could not be verified."
	end

	if love.filesystem.getInfo(backupfile) then
		success, message = love.filesystem.remove(backupfile)
		if not success then
			love.filesystem.remove(temporaryfile)
			return false, message
		end
	end

	if hadsave then
		success, message = os.rename(savepath, backuppath)
		if not success then
			love.filesystem.remove(temporaryfile)
			return false, message
		end
	end

	success, message = os.rename(
		love.filesystem.getSaveDirectory() .. "/" .. temporaryfile,
		savepath
	)
	if not success then
		if hadsave then
			local restored, restoremessage = os.rename(backuppath, savepath)
			if not restored then
				message = tostring(message) .. "; the previous save remains at " .. backupfile .. ": " .. tostring(restoremessage)
			end
		end
		love.filesystem.remove(temporaryfile)
		return false, message
	end

	if hadsave then
		success, message = love.filesystem.remove(backupfile)
		if not success then
			print("Could not remove suspend save backup: " .. tostring(message))
		end
	end

	return true
end

function writesuspendfile()
	local st = {}
	if marioworld == "M" then
		marioworld = 8
		mariolevel = 4
	end
	st.world = marioworld
	st.level = mariolevel
	st.coincount = mariocoincount
	st.score = marioscore
	st.players = players
	st.lives = mariolives
	st.size = {}
	st.character = {}
	st.fireenemy = {}
	st.colors = {}
	st.shoe = {}
	for i = 1, players do
		if objects["player"][i] then
			local p = objects["player"][i]
			st.size[i] = p.size
			st.character[i] = p.character
			if p.fireenemy then
				st.fireenemy[i] = p.fireenemy
				st.colors[i] = p.colors
			end
			--st.shoe[i] = p.shoe --needs to be changed for yoshi
		else
			st.size[i] = 1
		end
	end
	st.solidblockperma = solidblockperma
	--save collectables oh boy
	local c = false
	for i = 1, #collectablescount do
		if collectablescount[i] > 0 then
			c = true
			break
		end
	end
	if c then
		st.collectables = collectables
		st.collectablescount = collectablescount
	end
	st.animationnumbers = animationnumbers
	
	st.mappack = mappack
	st.mappackfolder = mappackfolder

	local s = JSON:encode_pretty(st)
	return writesuspenddata(savesfolder .. "/" .. mappack .. ".suspend", s)
end

function suspendgame()
	local success, message = writesuspendfile()
	if not success then
		print("Failed to save suspend file: " .. tostring(message))
		notice.new("Failed to save game.\n" .. tostring(message), notice.red, 6)
		return false
	end

	local noticekey = alwaysdeletesuspend and "game suspended!" or "game saved!"
	notice.new(TEXT[noticekey], nil, 3)
	return true
end

function continuegame()
	savefile = savesfolder .. "/" .. mappack .. ".suspend"
	if not love.filesystem.getInfo(savefile) then
		return
	end
	
	local s = love.filesystem.read(savefile)
	local st = JSON:decode(s)
	
	mariosizes = {}
	mariolives = {}
	
	marioworld = st.world
	mariolevel = st.level
	mariocoincount = st.coincount
	marioscore = st.score
	players = st.players
	if mariolivecount ~= false then
		mariolives = st.lives
	end
	mariosizes = st.size
	--mariocharacter = st.character
	for i = 1, #st.character do
		if mariocharacter[i] and st.character[i] then
			local keep_colors = false
			if mariocharacter[i] == st.character[i] then
				keep_colors = true
			end
			setcustomplayer(st.character[i], i, keep_colors)
		end
	end
	--[[for i, shoe in pairs(st.shoe) do
		marioproperties[i].shoe = shoe
	end]]
	for i, fireenemy in pairs(st.fireenemy) do
		marioproperties[i].fireenemy = fireenemy
	end

	for i, customcolors in pairs(st.colors) do
		marioproperties[i].customcolors = customcolors
	end
	mappack = st.mappack
	mappackfolder = st.mappackfolder

	loadbackground("1-1.txt")

	if solidblockperma then
		solidblockperma = st.solidblockperma
	end
	if st.collectables and st.collectablescount then
		collectables = st.collectables
		collectablescount = st.collectablescount
	end
	if st.animationnumbers then
		animationnumbers = st.animationnumbers
	end
end

function changescale(s, fullscreen)
	if android or (s == 5) then
		local window_resizable = true
		if android then
			scale = 1
			window_resizable = false
			fullscreen = true
		elseif fullscreen then
			local w, h = love.window.getDesktopDimensions()
			scale = math.max(1, math.floor(w/(width*16)))
		else
			scale = 4
		end
		resizable = true
		
		uispace = math.floor(width*16*scale/4)
		love.window.setMode(width*16*scale, 224*scale, {fullscreen=fullscreen, vsync=vsync, msaa=fsaa, resizable=window_resizable, minwidth=width*16, minheight=224, highdpi=false, usedpiscale=false}) --27x14 blocks (15 blocks actual height)
		
		gamewidth, gameheight = love.graphics.getDimensions()
		if android then
			gamewidth, gameheight = width*16, height*16
		elseif fullscreen then
			gamewidth, gameheight = width*16*scale, height*16*scale
		end
		winwidth, winheight = getWindowSize()

		canvas = love.graphics.newCanvas(width*16*scale, height*16*scale)
		canvas:setFilter("nearest", "nearest")
		
		if shaders then
			shaders:refresh()
		end
	else
		scale = s
		resizable = false
		
		if fullscreen then
			fullscreen = true
			scale = 2
			love.window.setMode(800, 600, {fullscreen=fullscreen, vsync=vsync, msaa=fsaa, highdpi=false, usedpiscale=false})
		end
		
		uispace = math.floor(width*16*scale/4)
		love.window.setMode(width*16*scale, height*16*scale, {fullscreen=fullscreen, vsync=vsync, msaa=fsaa, highdpi=false, usedpiscale=false}) --27x14 blocks (15 blocks actual height)
		
		gamewidth, gameheight = love.graphics.getDimensions()
		winwidth, winheight = getWindowSize()
		
		if shaders then
			shaders:refresh()
		end
	end
end

--resizing stuff
function love.resize(w, h)
	winwidth, winheight = w, h
	if resizable then
		if winwidth < (width*16*scale)*1.5 or winheight < (224*scale)*1.5 then
			canvas:setFilter("linear", "linear")
		else
			canvas:setFilter("nearest", "nearest")
		end
		--[[if winwidth/(width*16*scale) and winheight/(224*scale) == math.floor(winheight/(224*scale)) then
			canvas:setFilter("nearest", "nearest")
		else
			canvas:setFilter("linear", "linear")
		end]]
	end
	if shaders then
		shaders:refresh()
	end
end	

function getWindowSize(setW, setH)
	local w, h
	if fullscreen then
		w, h = love.window.getDesktopDimensions()
	else
		if setW and setH then
			w, h = setW, setH
		else
			w, h = love.graphics.getDimensions()
		end
		if DPIFix and resizable then
			local factor = DPIFix
			if not (type(DPIFix) == "number") then
				factor = 2
			end
			w, h = w*factor, h*factor
		end
	end
	return w, h
end

lgs = love.graphics.setScissor
function love.graphics.setScissor(x, y, w, h)
	if x and y and w and h then
		lgs(x, y, w, h)
	else
		lgs()
	end
end

lmx = love.mouse.getX
function love.mouse.getX()
	if android then
		local x,y = androidGetMouse()
		return x
	end
	local x = lmx()
	if resizable and letterboxfullscreen and canvas then
		local cw, ch = canvas:getWidth(), canvas:getHeight()--current size
		local tw, th = winwidth, winheight--target size
		local s
		if cw/tw > ch/th then s = tw/cw
		else s = th/ch end
		x = math.max(0, math.min(cw*s, x - ((tw*0.5)-(cw*s*0.5))))/s
	elseif resizable then
		x = x/(winwidth/gamewidth)
	end
	return x
end
lmy = love.mouse.getY
function love.mouse.getY()
	if android then
		local x,y = androidGetMouse()
		return y
	end
	local y = lmy()
	if resizable and letterboxfullscreen and canvas then
		local cw, ch = canvas:getWidth(), canvas:getHeight()--current size
		local tw, th = winwidth, winheight--target size
		local s
		if cw/tw > ch/th then s = tw/cw
		else s = th/ch end
		y = math.max(0, math.min(ch*s, y - ((th*0.5)-(ch*s*0.5))))/s
	elseif resizable then
		y = y/(winheight/gameheight)
	end
	return y
end
function love.mouse.getPosition()
	if android then
		return androidGetMouse()
	end
	local x, y = love.mouse.getX(), love.mouse.getY()
	return x, y
end

--konami code: marks every world of the open mappack as reached, returns how many were newly unlocked
function konami_unlockworlds()
	if not mappack or not mappacklevels then
		return 0
	end
	if not reachedworlds[mappack] then
		reachedworlds[mappack] = {}
	end
	local worlds = reachedworlds[mappack]
	local count = 0
	for i = 1, #mappacklevels do
		--only worlds that actually exist, so the world select never offers one that can't load
		if love.filesystem.getInfo(mappackfolder .. "/" .. mappack .. "/" .. i .. "-1.txt") then
			if not worlds[i] then
				count = count + 1
			end
			worlds[i] = true
		elseif worlds[i] == nil then
			worlds[i] = false --keeps the indexes in order for the save string
		end
	end
	return count
end

--marks every world of any mappack as reached, without it being the open one: a world exists if it has an N-1.txt
--returns how many were newly unlocked
function unlockmappackworlds(folder, name)
	local items = love.filesystem.getDirectoryItems(folder .. "/" .. name)
	local exists = {}
	local last = 0
	for _, s in ipairs(items) do
		local w = tonumber(s:match("^(%d+)%-1%.txt$"))
		if w and w >= 1 and w <= maxworlds then
			exists[w] = true
			last = math.max(last, w)
		end
	end
	if last == 0 then
		return 0
	end
	if not reachedworlds[name] then
		reachedworlds[name] = {}
	end
	local worlds = reachedworlds[name]
	local count = 0
	for i = 1, last do
		if exists[i] then
			if not worlds[i] then
				count = count + 1
			end
			worlds[i] = true
		elseif worlds[i] == nil then
			worlds[i] = false --keeps the indexes in order for the save string
		end
	end
	return count
end

--every world of every mappack in both mappack folders (mounted DLC included), returns how many were newly unlocked
function unlockallmappackworlds()
	local count = 0
	for _, folder in ipairs({"alesans_entities/mappacks", "mappacks"}) do
		if love.filesystem.getInfo(folder, "directory") then
			for _, name in ipairs(love.filesystem.getDirectoryItems(folder)) do
				if love.filesystem.getInfo(folder .. "/" .. name .. "/settings.txt") then
					count = count + unlockmappackworlds(folder, name)
				end
			end
		end
	end
	return count
end

--konami code in a mappack whose worlds were all unlocked already (or the unlockallworldspersistently nitpick):
--every world of every mappack, from now on and every time the game starts
function unlockallworlds_setpersistent()
	unlockallworldspersistently = true
	unlockallmappackworlds()
	saveconfig()
end

----------------

function love.keypressed(key, scancode, isrepeat, textinput)
	if gameinputblocked() then
		return --the screen is fading
	end
	if key == "space" then key = " " end
	if debugconsole then
		if key == "backspace" and debuginputon then
			debuginput = debuginput:sub(1, -2)
		elseif key == "return" and debuginputon then
			func = loadstring(debuginput)
			ok, result = pcall(func) -- execute the chunk safely

			if ok then -- will be false if there is an error
				print('The result of loading is: ' .. tostring(result))
			else
				print('The following error happened: ' .. tostring(result))
			end
		elseif key == "tab" then
			debuginputon = not debuginputon
			if debuginputon then
				love.keyboard.setKeyRepeat(true)
			else
				love.keyboard.setKeyRepeat(false)
			end
		end
		if debuginputon then
			return
		end
	end

	if jsonerrorwindow.opened then
		jsonerrorwindow:keypressed(key)
		return
	end
	
	if keypromptvisible() then
		if keypromptfullyopen() and not isrepeat then
			keypromptenter("key", key)
			saveconfig()
		end
		return
	end

	--a key held since before the mouse or joystick took over doesn't keep moving the mappack selection
	if isrepeat and gamestate == "mappackmenu" and menuinputdevice ~= "keyboard" then
		return
	end
	menuinput_use("keyboard")

	--the custom hud value field's suggestions (customhud.lua) take up, down, tab, enter and escape first
	if customhud_autocompletekeypressed(key) then
		return
	end

	for i, v in pairs(guielements) do
		if v:keypress(key,textinput) then
			return
		end
	end
	
	if key == "return" and love.keyboard.isDown("lalt") then
		fullscreen = not fullscreen
		winwidth, winheight = getWindowSize()
		if fullscreen then
			changescale(5, fullscreen)
		else
			changescale(scale, fullscreen)
		end
		if gamestate == "game" then
			updatespritebatch()
		end
		return
	end
	
	if key == "0" and love.keyboard.isDown("lctrl") then
		HITBOXDEBUGANIMS = not HITBOXDEBUGANIMS
	elseif key == "l" and love.keyboard.isDown("lctrl") and love.keyboard.isDown("lshift") then
		logdump()
	elseif key == "f7" then
		ShowTime = not ShowTime
	elseif key == "f8" then
		ShowBattery = not ShowBattery
	elseif key == "f9" then
		ShowPlayerCoords = not ShowPlayerCoords
	elseif key == "f10" then
		if android then
			--hide ui
			androidHIDE = not androidHIDE
		else
			HITBOXDEBUG = not HITBOXDEBUG
		end
	elseif key == "f11" then
		local ctrlDown = love.keyboard.isDown("lctrl") or love.keyboard.isDown("rctrl")
		local shiftDown = love.keyboard.isDown("lshift") or love.keyboard.isDown("rshift")
		local altDown = love.keyboard.isDown("lalt") or love.keyboard.isDown("ralt")
		local guiDown = love.keyboard.isDown("lgui") or love.keyboard.isDown("rgui")
		if love.keyboard.isDown("lctrl") and not shiftDown and not altDown and not guiDown then
			ShowMemory = not ShowMemory
		elseif love.keyboard.isDown("lshift") and not ctrlDown and not altDown and not guiDown then
			ShowDrawCalls = not ShowDrawCalls
		elseif not ctrlDown and not shiftDown and not altDown and not guiDown then
			ShowFPS = not ShowFPS
		end
	elseif key == "f12" then
		love.mouse.setGrabbed(not love.mouse.isGrabbed())
	end
	
	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "lobby" or gamestate == "options" then
		--konami code
		if key == konami[konamii] or (android and key == androidkonami[konamii]) then--[[DROID]]
			konamii = konamii + 1
			if konamii == #konami+1 then
				if not konamisound:isPlaying() then
					playsound(konamisound)
				end
				gamefinished = true
				local hadmappack = mappack and mappacklevels and #mappacklevels > 0
				local unlockedworlds = konami_unlockworlds()
				saveconfig()
				konamii = 1
				notice.new("Cheats unlocked!")
				if unlockedworlds > 0 then
					notice.new("All worlds unlocked!")
				elseif hadmappack and not unlockallworldspersistently then
					--every world here was unlocked already: unlock every world of every mappack, for good
					unlockallworlds_setpersistent()
					notice.new("All worlds in all mappacks unlocked!")
				end
			end
		else
			konamii = 1
		end
		
		menu_keypressed(key, unicode, isrepeat)
	elseif gamestate == "game" then
		if not isrepeat then
			pausebuffer_press("key", key)
		end
		game_keypressed(key, textinput, isrepeat)
	elseif gamestate == "levelscreen" or gamestate == "gameover" then
		levelscreen_keypressed(key)
	elseif gamestate == "filebrowser" then
		filebrowser_keypressed(key, textinput)
	end
end

function love.keyreleased(key, unicode)
	if key == "space" then key = " " end
	guielement_keyrepeat_keyreleased(key)
	if gamestate == "menu" or gamestate == "options" then
		menu_keyreleased(key, unicode)
	elseif gamestate == "game" then
		if pausebuffer_release("key", key) then
			sliderkey_keyreleased()
		else
			game_keyreleased(key, unicode)
		end
	elseif gamestate == "filebrowser" then
		filebrowser_keyreleased(key, unicode)
	end
end

function love.textinput(c)
	if android --[[and not androidtest]] then --[[DROID]]
		love.keypressed(c,nil,nil,"textinput")
	else
		if debugconsole and debuginputon then
			debuginput = debuginput .. c
		end
	end
end

function love.mousepressed(x, y, button, istouch)
	if gameinputblocked() then
		return --the screen is fading
	end
	button = nummousebutton(button)
	if android then
		if istouch == true then
			return false
		elseif androidtest and istouch ~= "simulated" then
			love.touchpressed(1,x,y)
			return false
		end
	elseif resizable and letterboxfullscreen and canvas then
		x, y = love.mouse.getPosition()
	elseif resizable then
		x, y = x/(winwidth/gamewidth), y/(winheight/gameheight)
	end

	if jsonerrorwindow.opened then
		jsonerrorwindow:mousepressed(x, y, button)
		return
	end

	menuinput_use("mouse") --clicks and the wheel

	--a notice that stays until it's clicked (accessibility: click to dismiss)
	if button == "l" and notice.mousepressed(x, y) then
		return
	end
	--the mouse wheel over a page of accessibility settings that doesn't all fit
	if accessibility_mousepressed(x, y, button) then
		return
	end
	
	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "lobby" or gamestate == "options" then
		menu_mousepressed(x, y, button)
	elseif gamestate == "game" then
		game_mousepressed(x, y, button)
	elseif gamestate == "filebrowser" then
		filebrowser_mousepressed(x, y, button)
	end
	
	--animations priorities
	if gamestate == "game" and animationguilines and editormode and editormenuopen and (not changemapwidthmenu) and (not guielements["animationselectdrop"].extended) and editorstate == "animations" then
		local b = false
		for i, v in pairs(animationguilines) do
			for k, w in pairs(v) do
				if w:haspriority() then
					w:click(x, y, button)
					return
				end
			end
		end
		
		if x >= animationguiarea[1]*scale and y >= animationguiarea[2]*scale and x < animationguiarea[3]*scale and y < animationguiarea[4]*scale then
			addanimationtriggerbutton:click(x, y, button)
			addanimationconditionbutton:click(x, y, button)
			addanimationactionbutton:click(x, y, button)
			
			for i, v in pairs(animationguilines) do
				for k, w in pairs(v) do
					if w:click(x, y, button) then
						return
					end
				end
			end
		end
	end
	
	if ignoregui then
		ignoregui = false
		return
	end
	
	for i, v in pairs(guielements) do
		if v.priority then
			if v:click(x, y, button) then
				return
			end
		end
	end
	
	for i, v in pairs(guielements) do
		if not v.priority then
			if v:click(x, y, button) then
				return
			end
		end
	end
end

function love.mousereleased(x, y, button, istouch)
	button = nummousebutton(button)
	if android then
		if istouch == true then
			return false
		elseif androidtest and istouch ~= "simulated" then
			love.touchreleased(1,x,y)
			return false
		end
	elseif resizable and letterboxfullscreen and canvas then
		x, y = love.mouse.getPosition()
	elseif resizable then
		x, y = x/(winwidth/gamewidth), y/(winheight/gameheight)
	end

	if jsonerrorwindow.opened then
		jsonerrorwindow:mousereleased(x, y, button)
		return
	end

	if gamestate == "menu" or gamestate == "options" or gamestate == "mappackmenu" or gamestate == "utils" then
		menu_mousereleased(x, y, button)
	elseif gamestate == "game" then
		game_mousereleased(x, y, button)
	elseif gamestate == "filebrowser" then
		filebrowser_mousereleased(x, y, button)
	end
	
	if ignoregui then
		ignoregui = false
		return
	end
	
	for i, v in pairs(guielements) do
		v:unclick(x, y, button)
	end
end

function love.mousemoved(x, y, dx, dy, istouch)
	if gameinputblocked() then
		return --the screen is fading
	end
	if android then
		if istouch == true then
			return false
		elseif androidtest and istouch ~= "simulated" then
			if love.mouse.isDown("l","notAndroid") then
				love.touchmoved(1,x,y,dx,dy)
			end
			return false
		end
	elseif resizable and letterboxfullscreen and canvas then
		x, y = love.mouse.getPosition()
		local cw, ch = canvas:getWidth(), canvas:getHeight()--current size
		local tw, th = winwidth, winheight--target size
		local s
		if cw/tw > ch/th then s = tw/cw
		else s = th/ch end
		dx, dy = dx/(s), dy/(s)
	elseif android or resizable then
		x, y = x/(winwidth/gamewidth), y/(winheight/gameheight)
		dx, dy = dx/(winwidth/gamewidth), dy/(winheight/gameheight)
	end
	if dx ~= 0 or dy ~= 0 then
		menuinput_use("mouse")
	end
	if gamestate == "menu" or gamestate == "options" or gamestate == "mappackmenu" then
		menu_mousemoved(x, y, dx, dy)
	elseif gamestate == "game" then
		if editormode then
			editor_mousemoved(x, y, dx, dy)
		end
		aimsource_mousemoved(dx, dy) --the portal gun goes to the mouse (only while the game is updating)
	end
end

function love.wheelmoved(x, y)
	--how far the wheel turned (1 for a notch, less or more for fine scrolling wheels and touchpads),
	--for things that scroll by the real distance instead of one step per event (like long dropdown lists)
	mousewheelamount = math.abs((x ~= 0) and x or y)
	if x > 0 then
        love.mousepressed(love.mouse.getX(), love.mouse.getY(), "wr")
    elseif x < 0 then
        love.mousepressed(love.mouse.getX(), love.mouse.getY(), "wl")
	elseif y > 0 then
        love.mousepressed(love.mouse.getX(), love.mouse.getY(), "wu")
    elseif y < 0 then
        love.mousepressed(love.mouse.getX(), love.mouse.getY(), "wd")
    end
	mousewheelamount = nil
end

function love.filedropped(file)
	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "utils" then
		menu_filedropped(file)
	elseif gamestate == "game" and editormode then
		editor_filedropped(file)
	end
end

--really lazy 0.10.0 conversion
local oldmouse_isDown = love.mouse.isDown
function love.mouse.isDown(b,notAndroid)
	b = mousebuttonnum(b)
	if android and not notAndroid then
		return androidMouseDown(b)
	end
	return oldmouse_isDown(b)
end

local nummousebuttont = {"l", "r", "m", "x1", "x2", l = 1, r = 2, m = 3, x1 = 4, x2 = 5}
function nummousebutton(b)
	if type(b) == "number" then
		return nummousebuttont[b] or "l"
	else
		return b
	end
end

function mousebuttonnum(b)
	if type(b) == "string" then
		return nummousebuttont[b] or 1
	else
		return b
	end
end

local oldkeyboard_isDown = love.keyboard.isDown
function love.keyboard.isDown(k)
	if k == " " then
		k = "space"
	end
	return oldkeyboard_isDown(k)
end

function love.joystickpressed(joystick, button, simulated)
	if gameinputblocked() then
		return --the screen is fading
	end
	local joystick = joystick
	if not simulated then
		joystick = joystick:getID()
	end
	
	if keypromptvisible() then
		if keypromptfullyopen() then
			keypromptenter("joybutton", joystick, button)
			saveconfig()
		end
		return
	end
	
	menuinput_use("joystick")

	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "lobby" or gamestate == "options" then
		menu_joystickpressed(joystick, button)
	elseif gamestate == "game" then
		pausebuffer_press("joy", joystick, button)
		game_joystickpressed(joystick, button)
	elseif gamestate == "levelscreen" or gamestate == "gameover" then
		levelscreen_joystickpressed(joystick, button)
	end
end

function love.joystickreleased(joystick, button, simulated)
	local joystick = joystick
	if not simulated then
		joystick = joystick:getID()
	end
	
	if gamestate == "menu" or gamestate == "options" then
		menu_joystickreleased(joystick, button)
	elseif gamestate == "game" then
		if not pausebuffer_release("joy", joystick, button) then
			game_joystickreleased(joystick, button)
		end
	end
end

local function getjoysticki(i)
	local joysticks = love.joystick.getJoysticks()
	return joysticks[i]
end
function love.joystick.getHatCount(i)
	return getjoysticki(i):getHatCount()
end
function love.joystick.getHat(i, h) --id, hat
	if getjoysticki(i) then
		return getjoysticki(i):getHat(h)
	else
		return "c"
	end
end
function love.joystick.getAxisCount(i)
	return getjoysticki(i):getAxisCount()
end
function love.joystick.getAxis(i, j) --id, axis
	if getjoysticki(i) and getjoysticki(i).getAxis then
		return getjoysticki(i):getAxis(j)
	else
		return 0 --workaround for annoying joystick bug
	end
end
function love.joystickadded(joystick)
	if android and notice then
		if joystick:isGamepad() then
			local gamepadName = joystick:getName()
			if gamepadName then
				notice.new(string.format("%s connected!", gamepadName), nil)
			else
				notice.new(string.format("Unknown gamepad connected!", gamepadName), nil)
			end
		end
	end
end
function love.joystick.isDown(i, b)
	if getjoysticki(i) then
		return getjoysticki(i):isDown(b)
	else
		return false
	end
end

function round(num, idp) --Not by me
	local mult = 10^(idp or 0)
	return math.floor(num * mult + 0.5) / mult
end

function getrainbowcolor(i)
	local whiteness = 255
	local r, g, b
	if i < 1/6 then
		r = 1
		g = i*6
		b = 0
	elseif i >= 1/6 and i < 2/6 then
		r = (1/6-(i-1/6))*6
		g = 1
		b = 0
	elseif i >= 2/6 and i < 3/6 then
		r = 0
		g = 1
		b = (i-2/6)*6
	elseif i >= 3/6 and i < 4/6 then
		r = 0
		g = (1/6-(i-3/6))*6
		b = 1
	elseif i >= 4/6 and i < 5/6 then
		r = (i-4/6)*6
		g = 0
		b = 1
	else
		r = 1
		g = 0
		b = (1/6-(i-5/6))*6
	end
	
	return {round(r*whiteness), round(g*whiteness), round(b*whiteness), 255}
end

function newRecoloredImage(path, tablein, tableout)
	local minalpha = 128
	local imagedata = love.image.newImageData( path )
	local width, height = imagedata:getWidth(), imagedata:getHeight()
	
	for y = 0, height-1 do
		for x = 0, width-1 do
			local oldr, oldg, oldb, olda = imagedata:getPixel(x, y)
			
			if olda > minalpha then
				for i = 1, #tablein do
					if oldr == tablein[i][1] and oldg == tablein[i][2] and oldb == tablein[i][3] then
						local r, g, b = unpack(tableout[i])
						imagedata:setPixel(x, y, r, g, b, olda)
					end
				end
			end
		end
	end
	
	return love.graphics.newImage(imagedata)
end

function string:split(d)
	local data = {}
	local from, to = 1, string.find(self, d)
	while to do
		table.insert(data, string.sub(self, from, to-1))
		from = to+d:len()
		to = string.find(self, d, from)
	end
	table.insert(data, string.sub(self, from))
	return data
end

function tablecontains(t, entry)
	for i, v in pairs(t) do
		if v == entry then
			return true
		end
	end
	return false
end

function tablecontainsi(t, entry)
	for i, v in pairs(t) do
		if v == entry then
			return i
		end
	end
	return false
end

function tablecontainsistring(t, entry)
	for i, v in pairs(t) do
		if tostring(v) == entry then
			return i
		end
	end
	return false
end

function getaveragecolor(imgdata, cox, coy)
	local minalpha = 127
	local xstart = (cox-1)*17
	local ystart = (coy-1)*17
	
	local r, g, b = 0, 0, 0
	
	local count = 0
	
	for x = xstart, xstart+15 do
		for y = ystart, ystart+15 do
			local pr, pg, pb, a = imgdata:getPixel(x, y)
			if a > minalpha then
				r, g, b = r+pr, g+pg, b+pb
				count = count + 1
			end
		end
	end
	
	r, g, b = r/count, g/count, b/count
	
	return r, g, b
end

function getaveragecolor2(imgdata, cox, coy)
	local minalpha = 127
	local xstart = (cox-1)*16
	local ystart = (coy-1)*16
	if imgdata:getHeight() > 16 then
		xstart = (cox-1)*17
		ystart = (coy-1)*17
	end
	
	local r, g, b = 0, 0, 0
	
	local count = 0
	
	for x = xstart, xstart+15 do
		for y = ystart, ystart+15 do
			local pr, pg, pb, a = imgdata:getPixel(x, y)
			if a > minalpha then
				r, g, b = r+pr, g+pg, b+pb
				count = count + 1
			end
		end
	end
	
	r, g, b = r/count, g/count, b/count
	
	return r, g, b
end

function keyprompt_update()
	if keypromptfullyopen() then
		for i = 1, prompt.joysticks do
			for j = 1, #prompt.joystick[i].validhats do
				local dir = love.joystick.getHat(i, prompt.joystick[i].validhats[j])
				if dir ~= "c" then
					keypromptenter("joyhat", i, prompt.joystick[i].validhats[j], dir)
					saveconfig()
					return
				end
			end
			
			for j = 1, prompt.joystick[i].axes do
				local value = love.joystick.getAxis(i, j)
				if value > prompt.joystick[i].axisposition[j] + joystickbinddeadzone then
					keypromptenter("joyaxis", i, j, "pos")
					saveconfig()
					return
				elseif value < prompt.joystick[i].axisposition[j] - joystickbinddeadzone then
					keypromptenter("joyaxis", i, j, "neg")
					saveconfig()
					return
				end
			end
		end
	end
end

function print_r (t, indent) --Not by me
	local indent=indent or ''
	for key,value in pairs(t) do
		io.write(indent,'[',tostring(key),']') 
		if type(value)=="table" then io.write(':\n') print_r(value,indent..'\t')
		else io.write(' = ',tostring(value),'\n') end
	end
end

function love.focus(f)
	if (not f) and gamestate == "game" and (not editormode) and (not levelfinished) and (not everyonedead) and (not CLIENT) and (not SERVER) and (not dontPauseOnUnfocus) then
		pausegame(false)
	end
end

function openSaveFolder(subfolder) --By Slime
	if android then
		notice.new("On android try a file manager\nand go to:\nAndroid > data > Love.to.mario")
		filebrowser_load(subfolder or "")
		return true
	end

	local path = love.filesystem.getSaveDirectory()
	path = subfolder and path .. "/" .. subfolder or path
	
	local cmdstr
	local successval = 0
	
	if os.getenv("WINDIR") then -- lolwindows
		--cmdstr = "Explorer /root,%s"
		if path:match("LOVE") then --hardcoded to fix ISO characters in usernames and made sure release mode doesn't mess anything up -saso
			cmdstr = "Explorer %%appdata%%\\LOVE\\mari0"
		else
			cmdstr = "Explorer %%appdata%%\\mari0"
		end
		path = path:gsub("/", "\\")
		successval = 1
	elseif os.getenv("HOME") then
		if path:match("/Library/Application Support") then -- OSX
			cmdstr = "open \"%s\""
		else -- linux?
			cmdstr = "xdg-open \"%s\""
		end
	end
	
	-- returns true if successfully opened folder
	return cmdstr and os.execute(cmdstr:format(path)) == successval
end

function getupdate()
	local onlinedata, code = http.request("http://server.stabyourself.net/mari0/?mode=mappacks")
	
	if code ~= 200 then
		return false
	elseif not onlinedata then
		return false
	end
	
	local latestversion
	
	local split1 = onlinedata:split("<")
	for i = 2, #split1 do
		local split2 = split1[i]:split(">")
		if split2[1] == "latestversion" then
			latestversion = tonumber(split2[2])
		end
	end
	
	if latestversion and latestversion > marioversion then
		return true
	end
	return false
end

--TTF Printing
function properprintfast(s, x, y, size)
	if s == nil then
		return
	end
	local size = size or 1
	--use with emulogic or any 8x8 font
	love.graphics.setFont(font)
	love.graphics.print(s, x, y-scale, 0, size*scale, size*scale)
end
function properprintfastbackground(s, x, y, size)
	--outlines
	if s == nil then
		return
	end
	local size = size or 1
	love.graphics.setFont(fontback)
	love.graphics.print(s, x, y-scale, 0, size*scale, size*scale)
	love.graphics.setFont(font)
	love.graphics.print(s, x, y-scale, 0, size*scale, size*scale)
end
function properprintfastf(s, x, y, w, size) --word wrap
	if s == nil then
		return
	end
	local size = size or 1
	love.graphics.setFont(font)
	love.graphics.printf(s, x, y-scale, w, "left", 0, size*scale, size*scale)
end
function properprintFast(s, x, y, size)
	--CAPITALS
	if s == nil then
		return
	end
	local size = size or 1
	love.graphics.setFont(fontCAP)
	love.graphics.print(s, x, y-scale, 0, size*scale, size*scale)
end
function properprintFastbackground(s, x, y, size)
	if s == nil then
		return
	end
	local size = size or 1
	love.graphics.setFont(fontbackCAP)
	love.graphics.print(s, x, y-scale, 0, size*scale, size*scale)
	love.graphics.setFont(fontCAP)
	love.graphics.print(s, x, y-scale, 0, size*scale, size*scale)
end
--UTF-8 Printing
function properprintf(s, x, y, size)
	--UTF-8
	if s then
		local size = size or 1
		local startx = x
		for i, char, b in utf8.chars(tostring(s)) do
			if char == " " then
			elseif char == "\n" then
				x = startx-((i)*(8*size))*scale
				y = y + (10*size)*scale
			elseif fontquads[char] then
				love.graphics.draw(fontimage, fontquads[char], x+((i-1)*(8*size))*scale, y, 0, size*scale, size*scale)
			end
		end
	end
end
function properprintfbackground(s, x, y, include, color, size)
	--UTF-8 outline
	if s then
		local size = size or 1
		local startx, starty = x, y
		for i, char, b in utf8.chars(tostring(s)) do
			if char == " " then
			elseif char == "\n" then
				x = startx-((i)*(8*size))*scale
				y = y + (10*size)*scale
			elseif fontquadsback[char] then
				love.graphics.draw(fontbackimage, fontquadsback[char], x+((i-1)*(8*size)-size)*scale, y-(size)*scale, 0, size*scale, size*scale)
			end
		end
		
		if include ~= false then
			if color then
				love.graphics.setColor(color)
			end
			properprintf(s, startx, starty, size)
		end
	end
end
function properprintF(s, x, y, size)
	--UTF-8 CAPITALS
	if s then
		local contrast = accessibility_contrasttext() --increase contrast: grey text is drawn brighter
		local size = size or 1
		local startx = x
		for i, char, b in utf8.chars(tostring(s)) do
			if char == " " then
			elseif char == "\n" then
				x = startx-((i)*(8*size))*scale
				y = y + (10*size)*scale
			elseif fontquads[char] then
				love.graphics.draw(fontimage, fontquads[fontindexCAP[char]], x+((i-1)*(8*size))*scale, y, 0, size*scale, size*scale)
			end
		end
		accessibility_restoretext(contrast)
	end
end
function properprintFbackground(s, x, y, include, color, size)
	--UTF-8 CAPITALS OUTLINE
	if s then
		local size = size or 1
		local startx, starty = x, y
		for i, char, b in utf8.chars(tostring(s)) do
			if char == " " then
			elseif char == "\n" then
				x = startx-((i)*(8*size))*scale
				y = y + (10*size)*scale
			elseif fontquadsback[char] then
				love.graphics.draw(fontbackimage, fontquadsback[fontindexCAP[char]], x+((i-1)*(8*size)-size)*scale, y-(size)*scale, 0, size*scale, size*scale)
			end
		end
		
		if include ~= false then
			if color then
				love.graphics.setColor(color)
			end
			properprintF(s, startx, starty, size)
		end
	end
end
--Normal Mari0 Printing (no utf-8, Capitals may be displayed as a special character)
function properprint(s, x, y, size)
	if s == nil then
		return
	end
	local size = size or 1
	s = tostring(s)
	local startx = x
	local contrast = accessibility_contrasttext() --increase contrast: grey text is drawn brighter
	for i = 1, string.len(s) do
		local char = string.sub(s, i, i)
		if char == " " then
		elseif char == "\n" then
			x = startx-((i)*(8*size))*scale
			y = y + (10*size)*scale
		elseif fontquads[char] then
			love.graphics.draw(fontimage, fontquads[fontindexOLD[char]], x+((i-1)*(8*size))*scale, y, 0, size*scale, size*scale)
		end
	end
	accessibility_restoretext(contrast)
end
function properprintbackground(s, x, y, include, color, size)
	local size = size or 1
	local startx, starty = x, y
	local skip = 0
	for i = 1, string.len(tostring(s)) do
		if skip > 0 then
			skip = skip - 1
		else
			local char = string.sub(s, i, i)
			if char == " " then
			elseif char == "\n" then
				x = startx-((i)*(8*size))*scale
				y = y + (10*size)*scale
			elseif fontquadsback[char] then
				love.graphics.draw(fontbackimage, fontquadsback[fontindexOLD[char]], x+((i-1)*(8*size)-size)*scale, y-(size)*scale, 0, size*scale, size*scale)
			end
		end
	end
	
	if include ~= false then
		if color then
			love.graphics.setColor(color)
		end
		properprint(s, startx, starty, size)
	end
end

function bool2int(theboolean)
	return theboolean and 1 or 0
end

function rainbow(timer, hue_speed, saturation, value)
    timer = timer or 0
    hue_speed = hue_speed or 1
    saturation = saturation or 1
    value = value or 1

    local h = (timer * hue_speed) % 1

    -- HSV → RGB
    local r, g, b
    local i = math.floor(h * 6)
    local f = h * 6 - i
    local p = value * (1 - saturation)
    local q = value * (1 - f * saturation)
    local t = value * (1 - (1 - f) * saturation)

    i = i % 6

    if i == 0 then
        r, g, b = value, t, p
    elseif i == 1 then
        r, g, b = q, value, p
    elseif i == 2 then
        r, g, b = p, value, t
    elseif i == 3 then
        r, g, b = p, q, value
    elseif i == 4 then
        r, g, b = t, p, value
    elseif i == 5 then
        r, g, b = value, p, q
    end

    return r * 255, g * 255, b * 255
end

function lerp(start, stop, step)
    return start + (stop - start) * step
end

function rgb_to_hsv(colour)
    local r = colour[1] / 255
    local g = colour[2] / 255
    local b = colour[3] / 255

    local max = math.max(r, g, b)
    local min = math.min(r, g, b)
    local delta = max - min

    local h = 0
    local s = 0
    local v = max

    if max ~= 0 then
        s = delta / max
    end

    if delta ~= 0 then
        if max == r then
            h = (g - b) / delta
        elseif max == g then
            h = 2 + (b - r) / delta
        else
            h = 4 + (r - g) / delta
        end

        h = h / 6

        if h < 0 then
            h = h + 1
        end
    end

    return {h, s, v}
end

function hsv_to_rgb(hsv)
    local h = hsv[1]
    local s = hsv[2]
    local v = hsv[3]

    local i = math.floor(h * 6)
    local f = h * 6 - i

    local p = v * (1 - s)
    local q = v * (1 - f * s)
    local t = v * (1 - (1 - f) * s)

    local r, g, b

    i = i % 6

    if i == 0 then
        r, g, b = v, t, p
    elseif i == 1 then
        r, g, b = q, v, p
    elseif i == 2 then
        r, g, b = p, v, t
    elseif i == 3 then
        r, g, b = p, q, v
    elseif i == 4 then
        r, g, b = t, p, v
    elseif i == 5 then
        r, g, b = v, p, q
    end

    return {
        r * 255,
        g * 255,
        b * 255
    }
end

function hsv_lerp(colour1, colour2, step)
    local hsv1 = rgb_to_hsv(colour1)
    local hsv2 = rgb_to_hsv(colour2)

    -- Take the shortest path around the hue circle.
    local hue_diff = hsv2[1] - hsv1[1]

    if hue_diff > 0.5 then
        hsv1[1] = hsv1[1] + 1
    elseif hue_diff < -0.5 then
        hsv2[1] = hsv2[1] + 1
    end

    local hsv = {
        lerp(hsv1[1], hsv2[1], step),
        lerp(hsv1[2], hsv2[2], step),
        lerp(hsv1[3], hsv2[3], step)
    }

    hsv[1] = hsv[1] % 1

    return hsv_to_rgb(hsv)
end

local motion_curves = {
    sine = function(t)
        return 1 - math.cos((t * math.pi) / 2)
    end,

    quad = function(t)
        return t * t
    end,

    cubic = function(t)
        return t ^ 3
    end,

    quart = function(t)
        return t ^ 4
    end,

    quint = function(t)
        return t ^ 5
    end,

    back = function(t)
        return ((1.70158 + 1) * t ^ 3) - (1.70158 * t ^ 2)
    end,

    expo = function(t)
        if t == 0 then
            return 0
        end

        return 2 ^ (10 * t - 10)
    end,

    circ = function(t)
        return 1 - math.sqrt(1 - t * t)
    end,

    soft_snap = function(t)
        return t - math.sin(2 * math.pi * t) / (2 * math.pi)
    end,

    drift_pull = function(t)
        return t + 0.8 * t * (1 - t) * math.sin(2.5 * math.pi * t)
    end,

    arch = function(t)
        return t + 3.5 * t * (1 - t) * (0.5 - t)
    end,

    tidal = function(t)
        return t + 0.45 * math.sin(math.pi * t) * (1 - 2 * t) ^ 2
    end,

    dip = function(t)
        return t - 0.35 * math.sin(math.pi * t) * (1 - t)
    end,

    crest = function(t)
        return t + 0.35 * math.sin(math.pi * t) * t
    end,

    hook = function(t)
        return t + 1.2 * (t - t * t) * (0.3 - t)
    end
}

function motion_curve(t, curve, curve_in, curve_out, clamp_input, clamp_output)
    curve_in = curve_in or false
    curve_out = curve_out or false
    clamp_input = clamp_input or false
    clamp_output = clamp_output or false

    if clamp_input then
        t = math.max(0, math.min(t, 1))
    end

    if t == 0 or t == 1 then
        return t
    end

    local function get(value)
        local fn = motion_curves[curve]

        if fn then
            return fn(value)
        end

        return value
    end

    local out

    if curve_in and curve_out then
        if t < 0.5 then
            out = get(t * 2) / 2
        else
            out = (1 + (1 - get(2 * (1 - t)))) / 2
        end

    elseif curve_in then
        out = 1 - get(1 - t)

    else
        out = get(t)
    end

    if clamp_output then
        out = math.max(0, math.min(out, 1))
    end

    return out
end

--sorted list of every curve name in motion_curves, so animations can pick one at random
local motion_curve_names = {}

for name in pairs(motion_curves) do
    table.insert(motion_curve_names, name)
end

table.sort(motion_curve_names)

function random_motion_curve()
    return randomitem(motion_curve_names)
end

function ease_in_out_quad(t)
	t = math.max(0, math.min(t, 1))
	if t < 0.5 then
		return 2*t*t
	end
	return 1 - (2 - 2*t)^2/2
end

function ease_out_quad(t)
	t = math.max(0, math.min(t, 1))
	return 1 - (1 - t)^2
end

function get_corner_radius(width, height)
	return math.floor(math.min(width, height) / 4)
end

local function error_printer(msg, layer)
    print((debug.traceback("Error: " .. tostring(msg), 1+(layer or 1)):gsub("\n[^\n]+$", "")))
end

function love.errorhandler(msg)
    msg = tostring(msg)

    error_printer(msg, 2)

    if not love.window or not love.graphics or not love.event then
        return
    end
	
	if not love.graphics.isCreated() or not love.window.isOpen() then
		local success, status = pcall(love.window.setMode, 800, 600)
		if not success or not status then
			return
		end
	end

	-- Reset state.
	if love.mouse then
		love.mouse.setVisible(true)
		love.mouse.setGrabbed(false)
		love.mouse.setRelativeMode(false)
		if love.mouse.isCursorSupported() then
			love.mouse.setCursor()
		end
	end
	if love.joystick then
		-- Stop all joystick vibrations.
		for i,v in ipairs(love.joystick.getJoysticks()) do
			v:setVibration()
		end
	end
	local screenshot = false
	if love.graphics.captureScreenshot then
		love.graphics.captureScreenshot(function(s) screenshot = love.graphics.newImage(s) end)
	end

    -- Load.
    if love.audio then love.audio.stop() end
	playsound(errorsound)
	logdump()
	nologdump = true
    love.graphics.reset()
	love.graphics.setBackgroundColor(0, 0, 0)
	local fontscale = scale or 2
	if not font then
		font = love.graphics.newFont(8*scale)
		fontscale = 1
	end
	love.graphics.setFont(font)

    love.graphics.setColor(255, 255, 255, 255)

    local trace = debug.traceback()

    love.graphics.clear()

	local sanitizedmsg = {}
	for char in msg:gmatch(utf8.charpattern) do
		table.insert(sanitizedmsg, char)
	end
	sanitizedmsg = table.concat(sanitizedmsg)

	local err = {}
	local traceback = {}

	table.insert(err, "Error\n")
	table.insert(err, sanitizedmsg.."\n\n")

	if #sanitizedmsg ~= #msg then
		table.insert(err, "Invalid UTF-8 string in error message.")
	end

    for l in string.gmatch(trace, "(.-)\n") do
        if not string.match(l, "boot.lua") then
            l = string.gsub(l, "stack traceback:", "Traceback [" .. VERSION .. "]\n")
            table.insert(traceback, l)
        end
    end
	
    local p = table.concat(err, "\n")
    local p2 = table.concat(traceback, "\n")
	
    p = string.gsub(p, "\t", "")
    p = string.gsub(p, "%[string \"(.-)\"%]", "%1")

    p2 = string.gsub(p2, "\t", "")
	p2 = string.gsub(p2, "%[string \"(.-)\"%]", "%1")
	p2 = p2 .. "\n\nCrash saved in\nalesans_entities\\crashes"
	
	if love.filesystem and love.filesystem.createDirectory and love.filesystem.write and love.filesystem.getDirectoryItems then
		local dir = "alesans_entities/crashes"
		love.filesystem.createDirectory(dir)
		local items = love.filesystem.getDirectoryItems(dir) or {}
		local s = ""

		for _, w in pairs(err) do s = s .. w .. "\r\n" end
		for _, w in pairs(traceback) do s = s .. w .. "\r\n" end
		if VERSION then s = s .. "version: " .. VERSION end

		writenumberedfile(dir, CRASHLIMIT, s)
	end
	
    local function draw()
		if not love.graphics.isActive() then return end
		love.graphics.clear(love.graphics.getBackgroundColor())
		if screenshot then
			love.graphics.setColor(30, 30, 30)
			love.graphics.draw(screenshot, 0, 0, 0, love.graphics.getWidth()/screenshot:getWidth(), love.graphics.getHeight()/screenshot:getHeight())
			if gradientimg and width and height then
			 	love.graphics.setColor(0, 0, 0)
			 	love.graphics.draw(gradientimg, 0, 0, 0, love.graphics.getWidth()/(width*16), love.graphics.getHeight()/(height*16))
			end
		end
		love.graphics.setColor(255, 255, 255)
		love.graphics.printf({{255,255,255,255},p,{255,255,255,100},p2}, 10, 10, (love.graphics.getWidth() - 10)/fontscale, nil, 0, fontscale, fontscale)
		love.graphics.print("Mari0 AE Version " .. VERSIONSTRING, love.graphics.getWidth() - font:getWidth("Mari0 AE Version " .. VERSIONSTRING)*fontscale - 5*scale, love.graphics.getHeight() - 15*scale, 0, fontscale, fontscale)
		love.graphics.present()
    end
	
    draw()
	
	local e, a, b, c
	
	return function()
		love.event.pump()
 
		for e, a, b, c in love.event.poll() do
			if e == "quit" then
				return 1
			elseif e == "keypressed" and a == "escape" then
				return 1
			elseif e == "touchpressed" then
				local name = love.window.getTitle()
				if #name == 0 or name == "Untitled" then name = "Game" end
				local buttons = {"OK", "Cancel"}
				local pressed = love.window.showMessageBox("Quit "..name.."?", "", buttons)
				if pressed == 1 then
					return 1
				elseif pressed == 3 then
					copyToClipboard()
				end
			end
		end
 
		draw()
 
		if love.timer then
			love.timer.sleep(0.1)
		end
	end
end

function love.quit()
    if CLIENT or SERVER then
		net_quit()
	end
	logdump()
    return false
end

function logdump()
	if nologdump or NoLogDumping or logstring == "" then
		return
	end

    local dir = "alesans_entities/logs"
    if love.filesystem then
        love.filesystem.createDirectory(dir)
        writenumberedfile(dir, LOGLIMIT, logstring)
		logstring = ""
    end
end

--reads a nitpicks.json: returns its table with every key also in lowercase, or nil when the file isn't there or isn't
--a JSON object
function readnitpicksfile(path)
	if not love.filesystem.getInfo(path) then
		return nil
	end
	local data = love.filesystem.read(path)
	local ok, decoded = pcall(JSON.decode, JSON, data or "")
	if not ok or type(decoded) ~= "table" then
		return nil
	end
	local t = {}
	for i, v in pairs(decoded) do
		t[i] = v
		if type(i) == "string" then
			t[i:lower()] = v
		end
	end
	return t
end

GLOBALNITPICKSPATH = "alesans_entities/nitpicks.json"
localnitpicksactive = false --a mappack's nitpicks.json is what the nitpicks are set from right now
localnitpicks = nil --that mappack's nitpicks (only the ones it has), for accessibility_afterlocalnitpicks

--localpath: a mappack's nitpicks.json. Its nitpicks are put over the global ones, and the nitpicks it doesn't have
--keep their global values. Without localpath (or if that file isn't there), only the global nitpicks.json is used.
--Settings that only make sense once, when the game starts (console, android, dpifix, letterbox),
--are only read from the global file at startup.
function loadnitpicks(localpath)
	--shit i don't want to add
	--if people complain about stuff they can use this
	local startup = not nitpicksloadedonce
	nitpicksloadedonce = true
	nitpicks = false

	local global = readnitpicksfile(GLOBALNITPICKSPATH)
	local loc = localpath and readnitpicksfile(localpath)
	if not global and not loc then
		if startup then
			return
		end
		global = {} --(a nitpicks file was used before: everything goes back to off)
	end

	local t = {}
	for i, v in pairs(global or {}) do
		t[i] = v
	end
	if loc then
		for i, v in pairs(loc) do
			t[i] = v --only the nitpicks the mappack has replace the global ones
		end
	end
	localnitpicksactive = loc ~= nil
	localnitpicks = loc

	if defaultmari0maxyspeed == nil then
		defaultmari0maxyspeed = mari0maxyspeed
	end

	ForceDropShadow = t.dropshadow or t.forcedropshadow
	AutoAssistMode = t.assistmode
	PlayMusicInEditor = t.playmusicineditor
	DisableToolTips = t.disabletooltips
	DisableMouseInMainMenu = t.disablemouseinmainmenu
	if t.noportalgun then
		playertypei = 5
		playertype = playertypelist[playertypei]
		noportalgunfromnitpicks = true
	elseif noportalgunfromnitpicks then
		--the last nitpicks file took the portal gun away, this one doesn't
		playertypei = 1
		playertype = playertypelist[playertypei]
		noportalgunfromnitpicks = false
	end
	if t.mariomakergravity then
		mari0maxyspeed = smbmaxyspeed --SMB: 14
	else
		mari0maxyspeed = defaultmari0maxyspeed
	end
	if startup and t.mariomakergravity then
		maxyspeed = mari0maxyspeed
	end
	dontPauseOnUnfocus = t.dontpauseonunfocus
	FireButtonCannonHelmet = t.firebuttoncannonhelmet
	PipesInEditor = t.pipesineditor
	NoOnlineMultiplayerNames = t.noonlinemultiplayernames
	CustomPortalColors = t.customportalcolors
	UseButtonCappy = t.usebuttoncappy
	ShowPlayerCoords = t.showplayercoords
	NeverCustomEnemyBG = t.alwaysnocustomenemybg
	ShowTime = t.showtime
	ShowBattery = t.showbattery
	ShowFPS = t.showfps
	ShowMemory = t.showmemory
	ShowDrawCalls = t.showdrawcalls
	InfiniteLivesMultiplayer = t.infinitelivesmultiplayer
	SlowBackgrounds = t.slowbackgrounds
	NoMusic = t.nomusic
	AlwaysInfiniteTime = t.alwaysinfinitetime
	AlwaysInfiniteLives = t.alwaysinfinitelives
	CenterCamera = t.centercamera
	_3DMODE = t.render3d
	HITBOXDEBUG = t.viewhitboxes
	HITBOXDEBUGANIMS = t.viewanimationnumbers
	if startup then
		if t.letterbox ~= nil then
			letterboxfullscreen = t.letterbox --mouse inputs will be in the wrong place!
		end
		if t.pcversion then
			android = false
			androidsafe = true
		end
		if t.hideandroidbuttons then
			androidHIDE = true
		end
		if t.androidversion then
			android = t.androidversion
			androidtest = true
			changescale(scale, fullscreen)
		end
		if t.console then
			LoveConsole = true
			if love._openConsole then love._openConsole() end
		end
		DPIFix = t.dpifix
	end
	NoExitConfirmation = t.noexitconfirmation
	PersistentEditorTools = true
	if t.persistenteditortools == false then
		PersistentEditorTools = false
	end
	PersistentEditorToolsLocal = t.persistenteditortoolslocal
	NoEditorPreviews = t.noeditorpreviews
	EnemyToolHiddensAllowed = t.displayhiddenenemiesinspawner
	CompletelyCenteredCamera = t.completelycenteredcamera
	ModernMultiplayerCamera = t.modernmultiplayercamera
	SPLITSCREENISBACK = t.splitscreenmultiplayer
	HorizontalSplitScreen = t.horizontalsplitscreenviewports
	GOTTAGOFAST = t.hurrymode
	GOTTAGOFASTINSTANT = t.hurrymodeskipfanfare
	NoTransitions = t.disabletransitions
	INFINITEFIREBALLS = t.infinitefireballs
	SMWSwimming = t.smwwaterphysics
	NoLogDumping = t.nologdumping
	SkipIntro = t.skipintro
	FadeAvoidantShaders = t.fadeavoidantshaders
	ConsistentVineSpeed = t.consistentvinespeed
	OrderedMovementTypes = t.orderedmovementtypes
	InvincibleSnake = t.invinciblesnake
	MultipleJumping = t.multiplejumping
	ProbabilityPasser = t.probabilitypasser
	ImmortalComboMeter = t.immortalcombometer
	RemoveCooldowns = t.removecooldowns
	ClassicSpeedUpFastMusic = t.classicspeedupfastmusic
	ModernSizeChangeAnimation = t.modernsizechangeanimation
	NoAirSpeedCap = t.noairspeedcap
	InertiaPhysics = t.inertiaphysics
	MarioMakerBlockPhysics = t.mariomakerblockphysics
	MarioMakerPlayerPhysics = t.mariomakerplayerphysics
	DontFreezeOnSizeChange = t.dontfreezeonsizechange
	EasyPauseBufferInputs = t.easypausebufferinputs
	CameraSmoothing = t.camerasmoothing
	BackwardSmoothing = t.backwardsmoothing
	AutomaticEnemyReload = t.automaticenemyreload
	AutomaticBackgroundReload = t.automaticbackgroundreload
	AutomaticMapReload = t.automaticmapreload
	AutomaticAnimationReload = t.automaticanimationreload
	UnlockAllWorldsPersistently = t.unlockallworldspersistently

	if MarioMakerBlockPhysics then
		mushroomtime = mmmushroomtime
	else
		mushroomtime = classicmushroomtime
	end
end

--local nitpick loading: the open mappack's nitpicks.json (mappackfolder/mappack/nitpicks.json) is put over the
--global one. Nothing is read again while neither the mappack nor the last one had a nitpicks.json.
function loadlocalnitpicks()
	local path = mappackfolder .. "/" .. mappack .. "/nitpicks.json"
	if not love.filesystem.getInfo(path) and not localnitpicksactive then
		return
	end
	loadnitpicks(path)
	accessibility_afterlocalnitpicks(localnitpicks)
end

--puts the global nitpicks back after a mappack's nitpicks.json was used (menu, daily challenge, minigames)
function restoreglobalnitpicks()
	if not localnitpicksactive then
		return
	end
	loadnitpicks()
	accessibility_afterlocalnitpicks(nil)
end

function disablecheats()
	playertype = "portal"
	playertypei = 1
	bullettime = false
	speedtarget = 1
	portalknockback = false
	bigmario = false
	goombaattack = false
	sonicrainboom = false
	playercollisions = false
	infinitetime = AlwaysInfiniteTime
	infinitelives = AlwaysInfiniteLives
	darkmode = false
end

function convertoldsuspendfile()
	local s = love.filesystem.read("suspend")
	local st = JSON:decode(s)

	-- *ahem* sus. [crowd cheering]
	local suspendedmappackfolder = st.mappackfolder
	local suspendedmappack = st.mappack
	local success, message = writesuspenddata(
		suspendedmappackfolder:gsub("mappacks", "saves") .. "/" .. suspendedmappack .. ".suspend",
		s
	)
	if success then
		love.filesystem.remove("suspend")
	else
		print("Failed to migrate suspend file: " .. tostring(message))
	end
end

--sausage (don't ask)
function dothesausage(i)
	if i then
		if i == 1 and sausagesound then
			titleimage = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/title.png")
			goombaimage = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/goomba.png")
			goombaimageframes = math.floor(goombaimage:getWidth()/16)
			goombaquad = {}
			for y = 1, 4 do
				goombaquad[y] = {}
				for x = 1, goombaimageframes do
					goombaquad[y][x] = love.graphics.newQuad((x-1)*16, (y-1)*16, 16, 16, goombaimage:getWidth(), 64)
				end
			end
			plantimg = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/plant.png")
			axeimg = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/axe.png")
			castleflagimg = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/castleflag.png")
			peachimg = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/peach.png")
			toadimg = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/toad.png")
			starimg = love.graphics.newImage("graphics/" .. graphicspack .. "/nippon/star.png")
			love.graphics.setBackgroundColor(0, 0, 0)
		end
	else
		if sausagesound then
			playsound(sausagesound)
			sausagesound = nil
		end
	end
end

function shallowcopy(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in pairs(orig) do
            copy[orig_key] = orig_value
        end
    else -- number, string, boolean, etc
        copy = orig
    end
    return copy
end

function deepcopy(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in next, orig, nil do
            copy[deepcopy(orig_key)] = deepcopy(orig_value)
        end
        setmetatable(copy, deepcopy(getmetatable(orig)))
    else -- number, string, boolean, etc
        copy = orig
    end
    return copy
end

function countlines(str)
    if str == "" then return 0 end
    return select(2, str:gsub("\n", "")) + 1
end

--how much the game's canvas is scaled to fit the window (letterboxed), measured from the canvas and the window.
--Without a resizable window the game is drawn straight to the window, so nothing is scaled
function getCanvasSize()
	if not (resizable and canvas) then
		return 1
	end
	local cw, ch = canvas:getDimensions()
	local tw, th = love.graphics.getDimensions()
	if cw/tw > ch/th then
		return tw/cw
	end
	return th/ch
end

function newsound(soundname, soundtype, soundloop, soundvolume)
    local sound = love.audio.newSource("sounds/" .. soundname .. ".ogg", soundtype or "static")

	if soundloop or (soundloop == nil and soundtype == "stream") then
        sound:setLooping(true)
    end

	sound:setVolume(soundvolume or 1)

    return sound
end

function getlongeststring(t)
	local value = 0

	for _, v in ipairs(t) do
		value = math.max(value, #tostring(v))
	end

	return value
end

function serialise(value)
	local valueType = type(value)
	local stack_overflow_strings = {
		"Object serialisation failed due to stack overflow.",
		"Object serialisation stopped due to stack overflow.",
		"Stack overflow occurred during object serialisation.",
		"Object serialisation reached the stack limit.",
		"Object serialisation exceeded the stack limit.",
		"Object serialisation could not continue due to stack overflow.",
		"Object serialisation was interrupted by a stack overflow.",
		"Object serialisation failed after reaching the stack limit.",
		"The stack limit was reached during object serialisation.",
		"The stack overflow limit was reached during object serialisation.",
		"Object serialisation encountered a stack overflow.",
		"Object serialisation terminated due to stack overflow.",
		"Object serialisation could not be completed due to stack overflow.",
		"Object serialisation exceeded the available stack space.",
		"Object serialisation stopped after reaching the stack limit.",
		"A stack overflow occurred while serialising the object.",
		"The object could not be serialised due to stack overflow.",
		"The object serialisation process reached the stack limit.",
		"The object could not be fully serialised due to stack overflow.",
		"Serialisation failed because the stack limit was reached.",
		"Serialisation stopped because the stack limit was reached.",
		"The stack overflow prevented object serialisation from completing.",
		"Object serialisation was unable to continue after a stack overflow.",
		"The object could not be serialised because of a stack overflow.",
		"Object serialisation failed after exceeding the stack limit."
	}

	if valueType ~= "table" then
		return tostring(value)
	end

	-- Check whether the table is a list
	local isList = true
	local count = 0
	local stack_overflow = false

	for key, _ in pairs(value) do
		count = count + 1

		if type(key) ~= "number" or key < 1 or key % 1 ~= 0 then
			isList = false
			break
		end
	end

	if isList then
		-- List
		local result = {}

		for i = 1, count do
			local success, serialised = pcall(serialise, value[i])

			if not success then
				stack_overflow = true
				break
			end

			table.insert(result, serialised)
		end

		output = "[" .. table.concat(result, ",") .. "]"
	else
		-- Dictionary
		local result = {}

		for key, val in pairs(value) do
			local successKey, serialisedKey = pcall(serialise, key)

			if not successKey then
				stack_overflow = true
				break
			end

			local successValue, serialisedValue = pcall(serialise, val)

			if not successValue then
				stack_overflow = true
				break
			end

			table.insert(result, serialisedKey .. ":" .. serialisedValue)
		end

		output = "{" .. table.concat(result, ",") .. "}"
	end

	if stack_overflow then
		stack_overflow_string = randomitem(stack_overflow_strings)
		output = output .. "\n\n" .. stack_overflow_string
		notice.new(stack_overflow_string, nil, 3)
	end

	return output
end

function randomitem(t)
	return t[math.random(#t)]
end

function print(...)
	local args = {...}
	local value = ""

	for i, v in ipairs(args) do
		value = value .. serialise(v)

		if i < #args then
			value = value .. "\t"
		end
	end

	value = value .. "\n"
	logstring = logstring .. value

	io.write(value)
end

-- without this, the game would lag on cropping many images
local cropcache = setmetatable({}, { __mode = "k" }) -- weak keys so graphics can be GC'd

-- Claude helped with this
function cropGraphic(graphic, quad)
    local byQuad = cropcache[graphic]
    if not byQuad then
        byQuad = setmetatable({}, { __mode = "k" })
        cropcache[graphic] = byQuad
    end

    local cropped = byQuad[quad]
    if cropped then return cropped end

    local x, y, width, height = quad:getViewport()
    cropped = love.graphics.newCanvas(width, height)

    love.graphics.push("all")
    love.graphics.setCanvas(cropped)
    love.graphics.clear(0, 0, 0, 0)
    love.graphics.origin()
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(graphic, quad, -x, -y)
    love.graphics.pop()   -- "all" already restores the canvas

    byQuad[quad] = cropped
    return cropped
end