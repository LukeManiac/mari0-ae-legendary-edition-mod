--Custom mappack HUD (Legendary Edition v1.6.0)
--
--A mappack can replace or add to the HUD with "hudlayout.json", next to its maps and settings.txt. Pictures come from
--the mappack's "hud" folder (or the game's own graphics), and "hud/quads.json" can split a picture into animation frames.
--The Course Maker edits all of it in Custom > Text > custom hud. See the README (v1.6.0) for the full format.
--
--hudlayout.json can be:
--  {"replacedefault": true, "hideextras": false, "elements": [ {element}, ... ]}
--  [ {element}, ... ]   (a list of elements: replacedefault is true)
--  {element}            (a single element: replacedefault is true)
--
--An element:
--  value                 an image name (valuetype "image"), a literal text (valuetype "text") or a variable key:
--                        "mariocoincount", ["mariolives", 1] (the 1st of mariolives) or "objects.player.1.key"
--  valuetype             "number", "int", "float", "string", "text", "array" or "image". Left out: worked out from the value
--  additionalchars       put at the start of the value text
--  additionalcharsatend  true: put at the end instead. "both": at both ends
--  localasset            true: images come from <mappack>/hud. Otherwise from the game's graphics
--  position              [x, y] in game pixels. Negative x or y count from the right or bottom of the screen
--  mindigits             numbers with fewer digits are filled with 0s at the start
--  maxdigits             numbers with more digits lose the extra digits on the left
--  default               used when the value doesn't exist (nil or false)
--  round                 false, true, "floor", "ceil", 5 (to the nearest 1/5) or [5, "floor"]
--  align                 text only: "left" (default), "center" or "right"
--  anchor                images only: overrides the quadanchor from quads.json
--  color                 [r, g, b] (0-255). Text defaults to the mappack's HUD colour, images to white
--  size                  text size or image scale (1 by default)
--  outline               true or false: overrides the HUD outline for this text
--  showif                a variable key: the element is only drawn while it's truthy, and not 0 or ""
--  separator             arrays only: what goes between the items (" " by default)

customhud = {
	elements = {},
	replacedefault = true,
	hideextras = false,
	extra = {}, --top-level keys of hudlayout.json this file doesn't know about, written back as they were
	images = {}, --loaded pictures by "local:" or "game:" plus the name, false when not found
	quads = {}, --quads.json by image name
	quadcache = {}, --built frames by image key
	timer = 0,
	loadedfor = false,
}

CUSTOMHUD_FILE = "hudlayout.json"
CUSTOMHUD_FOLDER = "hud"
CUSTOMHUD_QUADTIME = 0.1 --how long a frame lasts when quads.json has frames but no quadtime

CUSTOMHUD_TYPES = {"auto", "number", "int", "float", "string", "text", "array", "image"}
CUSTOMHUD_ALIGNS = {"left", "center", "right"}
CUSTOMHUD_CHARSAT = {"start", "end", "both"}
CUSTOMHUD_ROUNDS = {"none", "round", "floor", "ceil"}

--the order fields are written in, so the file stays easy to read
local FIELDORDER = {"value", "valuetype", "additionalchars", "additionalcharsatend", "localasset", "position",
	"mindigits", "maxdigits", "default", "round", "align", "anchor", "color", "size", "outline", "showif", "separator"}

local ANCHORS = {
	topleft = {0, 0}, topcenter = {0.5, 0}, topright = {1, 0},
	leftcenter = {0, 0.5}, center = {0.5, 0.5}, rightcenter = {1, 0.5},
	bottomleft = {0, 1}, bottomcenter = {0.5, 1}, bottomright = {1, 1},
}
--other spellings people are likely to use
ANCHORS.centerleft = ANCHORS.leftcenter
ANCHORS.centerright = ANCHORS.rightcenter
ANCHORS.middle = ANCHORS.center
ANCHORS.top = ANCHORS.topcenter
ANCHORS.bottom = ANCHORS.bottomcenter
ANCHORS.left = ANCHORS.leftcenter
ANCHORS.right = ANCHORS.rightcenter

local NUMERICTYPES = {number = true, int = true, integer = true, float = true}

------------------------------------------------------------
-- paths and loading
------------------------------------------------------------

function customhud_mappackpath()
	return mappackfolder .. "/" .. mappack
end

function customhud_folder()
	return customhud_mappackpath() .. "/" .. CUSTOMHUD_FOLDER
end

local function readjsonfile(path)
	if not love.filesystem.getInfo(path) then
		return nil
	end
	local s = love.filesystem.read(path)
	if not s then
		return nil, "can't read " .. path
	end
	local oldcrash = JSONcrashgame
	JSONcrashgame = false --a broken file shows a notice instead of crashing
	local ok, result = pcall(function() return JSON:decode(s) end)
	JSONcrashgame = oldcrash
	if not ok or type(result) ~= "table" then
		return nil, "error"
	end
	return result
end

local function isarray(t)
	if type(t) ~= "table" then
		return false
	end
	local n = 0
	for _ in pairs(t) do
		n = n + 1
	end
	return n == #t
end

--strips ".png" so "tickle" and "tickle.png" are the same picture
local function imagename(name)
	name = tostring(name)
	if name:lower():sub(-4) == ".png" then
		name = name:sub(1, -5)
	end
	return name
end

function customhud_clearimages()
	customhud.images = {}
	customhud.quadcache = {}
end

--reads hudlayout.json and hud/quads.json of the open mappack. Unsaved changes made in the Course Maker are kept while
--it's open (saving the custom text reloads it), unless force is true (the tab's refresh data button)
function customhud_load(force)
	if not force and editormode and gamestate == "game" and customhud_editor and customhud_editor.dirty and mappackfolder and mappack
		and customhud.loadedfor == customhud_mappackpath() then
		return
	end
	if customhud_editor then
		customhud_editor.dirty = false
	end
	customhud.elements = {}
	customhud.replacedefault = true
	customhud.hideextras = false
	customhud.extra = {}
	customhud.quads = {}
	customhud_clearimages()
	customhud.loadedfor = false
	if not (mappackfolder and mappack) then
		return
	end
	customhud.loadedfor = customhud_mappackpath()

	local t, err = readjsonfile(customhud_mappackpath() .. "/" .. CUSTOMHUD_FILE)
	if err then
		notice.new("hudlayout.json has an error in it,\nthe default hud is used", notice.red, 4)
	elseif t then
		local list
		if isarray(t) then
			list = t
		elseif t.value ~= nil then
			list = {t}
		else
			list = t.elements or {}
			if t.replacedefault ~= nil then
				customhud.replacedefault = (t.replacedefault ~= false)
			end
			customhud.hideextras = (t.hideextras == true)
			for k, v in pairs(t) do
				if k ~= "elements" and k ~= "replacedefault" and k ~= "hideextras" then
					customhud.extra[k] = v
				end
			end
		end
		for _, el in ipairs(list) do
			if type(el) == "table" then
				table.insert(customhud.elements, el)
			end
		end
	end

	local q, qerr = readjsonfile(customhud_folder() .. "/quads.json")
	if qerr then
		notice.new("hud/quads.json has an error in it,\nhud images are drawn whole", notice.red, 4)
	elseif q then
		for name, data in pairs(q) do
			if type(data) == "table" then
				customhud.quads[imagename(name)] = data
			end
		end
	end
end

--whether the custom HUD is drawn right now
function customhud_active()
	if minigameplaying or dcplaying then
		return false
	end
	return #customhud.elements > 0
end

--whether the default HUD's score, coins, world and time are left out
function customhud_replacesdefault()
	return customhud_active() and customhud.replacedefault
end

--whether the collectables, keys, health and neurotoxin lines are left out
function customhud_hidesextras()
	return customhud_active() and customhud.hideextras
end

function customhud_update(dt)
	customhud.timer = customhud.timer + dt
	if customhud.timer > 3600 then
		customhud.timer = customhud.timer - 3600
	end
end

local function getimage(name, localasset)
	name = imagename(name)
	local key
	if localasset then
		key = "local:" .. name
	else
		key = "game:" .. name
	end
	if customhud.images[key] ~= nil then
		return customhud.images[key], key, name
	end
	local paths
	if localasset then
		paths = {customhud_folder() .. "/" .. name .. ".png"}
	else
		paths = {"graphics/" .. graphicspack .. "/" .. name .. ".png", "graphics/" .. name .. ".png"}
	end
	local img = false
	for _, path in ipairs(paths) do
		if love.filesystem.getInfo(path) then
			local ok, result = pcall(love.graphics.newImage, path)
			if ok then
				img = result
				break
			end
		end
	end
	customhud.images[key] = img
	return img, key, name
end

--the frames quads.json gives a picture: {anchor = {ax, ay}, frames = {quad, ...}, w, h, time}, or one whole frame
local function getframes(img, key, name)
	if customhud.quadcache[key] then
		return customhud.quadcache[key]
	end
	local iw, ih = img:getWidth(), img:getHeight()
	local data = customhud.quads[name]
	local f = {anchor = ANCHORS.topleft, frames = {}, sizes = {}, time = 0}
	if data then
		if type(data.quadanchor) == "string" and ANCHORS[data.quadanchor:lower()] then
			f.anchor = ANCHORS[data.quadanchor:lower()]
		end
		local qw, qh = iw, ih
		if type(data.quadsize) == "table" then
			qw = tonumber(data.quadsize[1]) or iw
			qh = tonumber(data.quadsize[2]) or ih
		end
		if type(data.quads) == "table" then
			for _, q in ipairs(data.quads) do
				if type(q) == "table" and tonumber(q[1]) and tonumber(q[2]) then
					local w = tonumber(q[3]) or qw
					local h = tonumber(q[4]) or qh
					table.insert(f.frames, love.graphics.newQuad(tonumber(q[1]), tonumber(q[2]), w, h, iw, ih))
					table.insert(f.sizes, {w, h})
				end
			end
		end
		f.time = tonumber(data.quadtime) or CUSTOMHUD_QUADTIME
	end
	customhud.quadcache[key] = f
	return f
end

------------------------------------------------------------
-- values
------------------------------------------------------------

--values that aren't one variable in the game
local COMPUTED = {
	hudworld = function()
		local world = marioworld
		if hudworldletter and tonumber(world) and world > 9 and world <= 9+#alphabet then
			world = alphabet:sub(world-9, world-9)
		elseif world == "M" then
			world = " "
		end
		return world
	end,
	hudtime = function()
		if mariotime then
			return math.ceil(mariotime)
		end
		return nil
	end,
	hudlives = function()
		if mariolives then
			return mariolives[1]
		end
		return nil
	end,
	hudkeys = function()
		local p = objects and objects["player"] and objects["player"][1]
		if p then
			return p.key
		end
		return nil
	end,
	hudhealth = function()
		local p = objects and objects["player"] and objects["player"][1]
		if p then
			return p.health
		end
		return nil
	end,
}

--a key's path: "mariocoincount" -> {"mariocoincount"}, "objects.player.1.key" -> {"objects", "player", 1, "key"},
--["mariolives", 1] stays as it is
local function keypath(key)
	if type(key) == "table" then
		return key
	end
	if type(key) ~= "string" or key == "" then
		return nil
	end
	local path = {}
	for part in key:gmatch("[^%.]+") do
		table.insert(path, tonumber(part) or part)
	end
	return path
end

--looks a variable key up. Functions and other objects never count (nothing in the game is called)
function customhud_lookup(key)
	local path = keypath(key)
	if not path or path[1] == nil then
		return nil
	end
	local v
	local first = path[1]
	if type(first) == "string" and COMPUTED[first] then
		v = COMPUTED[first]()
	else
		v = _G[first]
	end
	for i = 2, #path do
		if type(v) ~= "table" then
			return nil
		end
		local k = path[i]
		local nextv = v[k]
		if nextv == nil and type(k) == "string" and tonumber(k) then
			nextv = v[tonumber(k)]
		elseif nextv == nil and type(k) == "number" then
			nextv = v[tostring(k)]
		end
		v = nextv
	end
	local t = type(v)
	if t == "number" or t == "string" or t == "boolean" or t == "table" then
		return v
	end
	return nil
end

--the round setting as a mode and a step: true -> "round", 1. "floor" -> "floor", 1. 5 -> "round", 5. [5, "floor"] -> "floor", 5
function customhud_roundspec(r)
	if r == nil or r == false then
		return nil, 1
	elseif r == true then
		return "round", 1
	elseif type(r) == "string" then
		return r:lower(), 1
	elseif type(r) == "number" then
		return "round", r
	elseif type(r) == "table" then
		local step, mode = 1, "round"
		for _, v in ipairs(r) do
			if type(v) == "number" then
				step = v
			elseif type(v) == "string" then
				mode = v:lower()
			elseif v == true then
				mode = "round"
			end
		end
		return mode, step
	end
	return nil, 1
end

local function applyround(n, r, isint)
	local mode, step = customhud_roundspec(r)
	if r == nil and isint then
		mode = "floor"
	end
	if mode and step ~= 0 then
		local x = n*step
		if mode == "floor" then
			x = math.floor(x)
		elseif mode == "ceil" then
			x = math.ceil(x)
		else
			x = math.floor(x+0.5)
		end
		n = x/step
	end
	if isint and n ~= math.floor(n) then
		n = math.floor(n)
	end
	return n
end

--a number as text, with mindigits and maxdigits on the part before the point
function customhud_numbertostring(n, mindigits, maxdigits)
	if n ~= n or n == math.huge or n == -math.huge then
		return tostring(n)
	end
	local negative = n < 0
	local a = math.abs(n)
	local intpart, frac
	if a == math.floor(a) then
		intpart, frac = string.format("%.0f", a), ""
	else
		local s = string.format("%.10f", a):gsub("0+$", "")
		intpart, frac = s:match("^(%d+)%.(%d*)$")
		if not intpart then
			intpart, frac = s, ""
		end
	end
	maxdigits = tonumber(maxdigits)
	if maxdigits and maxdigits >= 1 and #intpart > maxdigits then
		intpart = intpart:sub(-math.floor(maxdigits))
	end
	mindigits = tonumber(mindigits)
	if mindigits and #intpart < mindigits then
		intpart = string.rep("0", math.floor(mindigits)-#intpart) .. intpart
	end
	local s = intpart
	if frac ~= "" then
		s = s .. "." .. frac
	end
	if negative then
		s = "-" .. s
	end
	return s
end

local function formatnumber(el, n)
	local isint = (el.valuetype == "int" or el.valuetype == "integer")
	n = applyround(n, el.round, isint)
	return customhud_numbertostring(n, el.mindigits, el.maxdigits)
end

--a value of any type as text, following the element's valuetype
local function formatvalue(el, v)
	local vt = el.valuetype
	if vt then
		vt = tostring(vt):lower()
	end
	if NUMERICTYPES[vt] then
		local n = tonumber(v)
		if n then
			return formatnumber(el, n)
		end
		return nil
	elseif vt == "string" then
		if type(v) == "table" then
			return nil
		end
		return tostring(v)
	elseif vt == "array" then
		if type(v) ~= "table" then
			return nil
		end
		local parts = {}
		for _, item in ipairs(v) do
			if type(item) == "number" then
				table.insert(parts, formatnumber(el, item))
			elseif type(item) ~= "table" then
				table.insert(parts, tostring(item))
			end
		end
		local sep = " "
		if el.separator ~= nil then
			sep = tostring(el.separator)
		end
		return table.concat(parts, sep)
	end
	--auto
	if type(v) == "number" then
		return formatnumber(el, v)
	elseif type(v) == "table" then
		local copy = {}
		for k, w in pairs(el) do
			copy[k] = w
		end
		copy.valuetype = "array"
		return formatvalue(copy, v)
	end
	return tostring(v)
end

local function addchars(el, s)
	local chars = el.additionalchars
	if chars == nil or chars == "" then
		return s
	end
	chars = tostring(chars)
	local at = el.additionalcharsatend
	if at == "both" then
		return chars .. s .. chars
	elseif at == true or at == "end" then
		return s .. chars
	end
	return chars .. s
end

--the text an element shows, or nil when there's nothing to show
function customhud_text(el)
	local vt = el.valuetype
	if vt then
		vt = tostring(vt):lower()
	end
	local s
	if vt == "text" then
		if el.value ~= nil then
			s = tostring(el.value)
		end
	else
		local v = customhud_lookup(el.value)
		if v ~= nil and v ~= false then
			s = formatvalue(el, v)
		end
	end
	if s == nil and el.default ~= nil then
		if type(el.default) == "number" then
			s = formatvalue(el, el.default)
		else
			s = tostring(el.default)
		end
	end
	if s == nil then
		return nil
	end
	return addchars(el, s)
end

local function shown(el)
	if el.showif == nil or el.showif == "" then
		return true
	end
	local v = customhud_lookup(el.showif)
	if v == nil or v == false or v == 0 or v == "" then
		return false
	end
	return true
end

------------------------------------------------------------
-- drawing
------------------------------------------------------------

--the element's position on the screen, in game pixels
local function elementposition(el)
	local x, y = 0, 0
	if type(el.position) == "table" then
		x = tonumber(el.position[1]) or 0
		y = tonumber(el.position[2]) or 0
	end
	if x < 0 then
		x = width*16 + x
	end
	if y < 0 then
		y = height*16 + y
	end
	return x, y
end

local function colour(el, fallback)
	if type(el.color) == "table" and tonumber(el.color[1]) then
		return {tonumber(el.color[1]) or 255, tonumber(el.color[2]) or 255, tonumber(el.color[3]) or 255, tonumber(el.color[4]) or 255}
	end
	return fallback
end

local function drawimageelement(el, x, y)
	local img, key, name = getimage(el.value, el.localasset == true)
	if not img and el.default ~= nil then
		img, key, name = getimage(el.default, el.localasset == true)
	end
	if not img then
		return nil
	end
	local size = tonumber(el.size) or 1
	local f = getframes(img, key, name)
	local anchor = f.anchor
	if type(el.anchor) == "string" and ANCHORS[el.anchor:lower()] then
		anchor = ANCHORS[el.anchor:lower()]
	end
	love.graphics.setColor(colour(el, {255, 255, 255}))
	local w, h
	if #f.frames > 0 then
		local i = 1
		if #f.frames > 1 and f.time > 0 then
			i = math.floor(customhud.timer/f.time) % #f.frames + 1
		end
		w, h = f.sizes[i][1], f.sizes[i][2]
		love.graphics.draw(img, f.frames[i], x*scale, y*scale, 0, size*scale, size*scale, w*anchor[1], h*anchor[2])
	else
		w, h = img:getWidth(), img:getHeight()
		love.graphics.draw(img, x*scale, y*scale, 0, size*scale, size*scale, w*anchor[1], h*anchor[2])
	end
	return x-w*anchor[1]*size, y-h*anchor[2]*size, w*size, h*size
end

local function drawtextelement(el, x, y)
	local s = customhud_text(el)
	if not s or s == "" then
		return nil
	end
	local size = tonumber(el.size) or 1
	local w = utf8.len(s)*8*size
	local align = el.align
	if align == "center" then
		x = x - w/2
	elseif align == "right" then
		x = x - w
	end
	local outlined = hudoutlined()
	if el.outline ~= nil then
		outlined = (el.outline == true)
	end
	local c = colour(el, hudtextcolor)
	local path = keypath(el.value)
	if path and (path[1] == "mariotime" or path[1] == "hudtime") then
		local timecolour = accessibility_timecolour() --low time warning (accessibility)
		if timecolour then
			c = timecolour
		end
	end
	love.graphics.setColor(c)
	if outlined then
		properprintFbackground(s, x*scale, y*scale, true, c, size)
	else
		properprintF(s, x*scale, y*scale, size)
	end
	return x, y, w, 8*size
end

function customhud_drawelement(el)
	if not shown(el) then
		el._bounds = nil
		return
	end
	local x, y = elementposition(el)
	local bx, by, bw, bh
	if tostring(el.valuetype):lower() == "image" then
		bx, by, bw, bh = drawimageelement(el, x, y)
	else
		bx, by, bw, bh = drawtextelement(el, x, y)
	end
	if bx then
		el._bounds = {bx, by, bw, bh}
	else
		el._bounds = nil
	end
end

--drawn by drawHUD, so it follows hudvisible, splitscreen and the levelscreen the same way the default HUD does
function customhud_draw()
	if not customhud_active() then
		return
	end
	for _, el in ipairs(customhud.elements) do
		customhud_drawelement(el)
	end
	love.graphics.setColor(hudtextcolor)
end

------------------------------------------------------------
-- saving
------------------------------------------------------------

local function encodestring(s)
	s = s:gsub('[%c"\\]', function(c)
		if c == '"' then
			return '\\"'
		elseif c == "\\" then
			return "\\\\"
		elseif c == "\n" then
			return "\\n"
		elseif c == "\r" then
			return "\\r"
		elseif c == "\t" then
			return "\\t"
		end
		return string.format("\\u%04x", c:byte())
	end)
	return '"' .. s .. '"'
end

local function encodevalue(v, indent)
	local t = type(v)
	if t == "string" then
		return encodestring(v)
	elseif t == "number" then
		if v == math.floor(v) and math.abs(v) < 1e15 then
			return string.format("%d", v)
		end
		return string.format("%.10g", v)
	elseif t == "boolean" then
		return tostring(v)
	elseif t == "table" then
		if isarray(v) then
			local parts = {}
			for _, w in ipairs(v) do
				table.insert(parts, encodevalue(w, indent))
			end
			return "[" .. table.concat(parts, ", ") .. "]"
		end
		local keys = {}
		for k in pairs(v) do
			if type(k) == "string" and k:sub(1, 1) ~= "_" then
				table.insert(keys, k)
			end
		end
		table.sort(keys)
		local parts = {}
		for _, k in ipairs(keys) do
			table.insert(parts, encodestring(k) .. ": " .. encodevalue(v[k], indent))
		end
		return "{" .. table.concat(parts, ", ") .. "}"
	end
	return "null"
end

--one element, with its fields in FIELDORDER and anything else after them
function customhud_encodeelement(el, indent)
	indent = indent or ""
	local lines = {}
	local done = {}
	for _, k in ipairs(FIELDORDER) do
		if el[k] ~= nil then
			table.insert(lines, indent .. "\t" .. encodestring(k) .. ": " .. encodevalue(el[k], indent .. "\t"))
			done[k] = true
		end
	end
	local rest = {}
	for k in pairs(el) do
		if type(k) == "string" and not done[k] and k:sub(1, 1) ~= "_" then
			table.insert(rest, k)
		end
	end
	table.sort(rest)
	for _, k in ipairs(rest) do
		table.insert(lines, indent .. "\t" .. encodestring(k) .. ": " .. encodevalue(el[k], indent .. "\t"))
	end
	return indent .. "{\n" .. table.concat(lines, ",\n") .. "\n" .. indent .. "}"
end

--writes hudlayout.json. With no elements left, the file is removed so the default HUD comes back
function customhud_save()
	local path = customhud_mappackpath() .. "/" .. CUSTOMHUD_FILE
	if #customhud.elements == 0 then
		if love.filesystem.getInfo(path) then
			love.filesystem.remove(path)
		end
		customhud_editor.dirty = false
		notice.new("Removed the custom hud", nil, 2)
		return
	end
	local lines = {"{"}
	table.insert(lines, '\t"replacedefault": ' .. tostring(customhud.replacedefault == true) .. ",")
	if customhud.hideextras then
		table.insert(lines, '\t"hideextras": true,')
	end
	local extrakeys = {}
	for k in pairs(customhud.extra) do
		table.insert(extrakeys, k)
	end
	table.sort(extrakeys)
	for _, k in ipairs(extrakeys) do
		table.insert(lines, "\t" .. encodestring(k) .. ": " .. encodevalue(customhud.extra[k], "\t") .. ",")
	end
	table.insert(lines, '\t"elements": [')
	local els = {}
	for _, el in ipairs(customhud.elements) do
		table.insert(els, customhud_encodeelement(el, "\t\t"))
	end
	table.insert(lines, table.concat(els, ",\n"))
	table.insert(lines, "\t]")
	table.insert(lines, "}")
	local ok = love.filesystem.write(path, table.concat(lines, "\n") .. "\n")
	if ok then
		customhud_editor.dirty = false
		notice.new("Saved custom hud!", nil, 2)
	else
		notice.new("Couldn't save hudlayout.json", notice.red, 3)
	end
end

------------------------------------------------------------
-- course maker: custom > text > custom hud
------------------------------------------------------------

customhud_editor = {
	selected = 0,
	dirty = false,
	dragging = false,
	labels = "",
	--the preview, in game pixels
	px = 228, py = 113, pw = 144, ph = 81, ps = 0.36,
}

local ED = customhud_editor

--the editor's text inputs and what they hold
local INPUTS = {"customhudvalue", "customhudchars", "customhudx", "customhudy", "customhudmindigits", "customhudmaxdigits", "customhuddefault", "customhudstep"}

local function setinput(name, s)
	local e = guielements[name]
	if not e then
		return
	end
	e.value = s or ""
	e.cursorpos = string.len(e.value)+1
	e:updatePos()
end

local function numtext(n)
	if n == nil then
		return ""
	end
	return customhud_numbertostring(n)
end

local function valuetext(el)
	local v = el.value
	if type(v) == "table" then
		local parts = {}
		for _, p in ipairs(v) do
			table.insert(parts, tostring(p))
		end
		return "[" .. table.concat(parts, ",") .. "]"
	elseif v == nil then
		return ""
	end
	return tostring(v)
end

local function indexof(list, v, fallback)
	for i, w in ipairs(list) do
		if w == v then
			return i
		end
	end
	return fallback or 1
end

local function selectedelement()
	return customhud.elements[ED.selected]
end

--the element dropdown's entries: "1 mariocoincount"
local function elementlabels()
	local entries = {}
	local maxchars = 17
	if guielements["customhudelement"] then
		maxchars = guielements["customhudelement"].width
	end
	for i, el in ipairs(customhud.elements) do
		local s = i .. " " .. valuetext(el)
		if utf8.len(s) > maxchars then
			s = utf8.sub(s, 1, maxchars-1) .. "."
		end
		table.insert(entries, s)
	end
	if #entries == 0 then
		entries = {"-"}
	end
	return entries
end

local function refreshlabels()
	local entries = elementlabels()
	local key = table.concat(entries, "\n")
	if key ~= ED.labels and guielements["customhudelement"] then
		ED.labels = key
		guielements["customhudelement"]:setentries(entries, math.max(1, ED.selected))
	end
end

--puts the selected element into the fields
local function fillfields()
	local el = selectedelement()
	if not el then
		for _, name in ipairs(INPUTS) do
			setinput(name, "")
		end
		return
	end
	setinput("customhudvalue", valuetext(el))
	local vt = "auto"
	if el.valuetype then
		vt = tostring(el.valuetype):lower()
		if vt == "integer" then
			vt = "int"
		end
	end
	guielements["customhudtype"].var = indexof(CUSTOMHUD_TYPES, vt, 1)
	guielements["customhudalign"].var = indexof(CUSTOMHUD_ALIGNS, el.align, 1)
	if el.additionalchars ~= nil then
		setinput("customhudchars", tostring(el.additionalchars))
	else
		setinput("customhudchars", "")
	end
	local at = "start"
	if el.additionalcharsatend == true or el.additionalcharsatend == "end" then
		at = "end"
	elseif el.additionalcharsatend == "both" then
		at = "both"
	end
	guielements["customhudcharsat"].var = indexof(CUSTOMHUD_CHARSAT, at, 1)
	local x, y = 0, 0
	if type(el.position) == "table" then
		x, y = tonumber(el.position[1]) or 0, tonumber(el.position[2]) or 0
	end
	setinput("customhudx", numtext(x))
	setinput("customhudy", numtext(y))
	setinput("customhudmindigits", numtext(tonumber(el.mindigits)))
	setinput("customhudmaxdigits", numtext(tonumber(el.maxdigits)))
	if el.default ~= nil then
		setinput("customhuddefault", tostring(el.default))
	else
		setinput("customhuddefault", "")
	end
	local mode, step = customhud_roundspec(el.round)
	guielements["customhudround"].var = indexof(CUSTOMHUD_ROUNDS, mode or "none", 1)
	if step == 1 then
		setinput("customhudstep", "")
	else
		setinput("customhudstep", numtext(step))
	end
	guielements["customhudlocal"].var = (el.localasset == true)
end

local function parsevalue(s, vt)
	if vt == "image" or vt == "text" then
		return s
	end
	local inner = s:match("^%[(.*)%]$") or s
	if inner:find(",") or s:sub(1, 1) == "[" then
		local path = {}
		for part in inner:gmatch("[^,]+") do
			part = part:match("^%s*(.-)%s*$")
			if part ~= "" then
				table.insert(path, tonumber(part) or part)
			end
		end
		return path
	end
	return s
end

--reads the fields back into the selected element
local function readfields()
	local el = selectedelement()
	if not el then
		return
	end
	local vt = CUSTOMHUD_TYPES[guielements["customhudtype"].var]
	if vt == "auto" then
		el.valuetype = nil
	elseif tostring(el.valuetype):lower() ~= vt then
		el.valuetype = vt
	end
	el.value = parsevalue(guielements["customhudvalue"].value, vt)

	local align = CUSTOMHUD_ALIGNS[guielements["customhudalign"].var]
	if align == "left" then
		el.align = nil
	else
		el.align = align
	end

	local chars = guielements["customhudchars"].value
	if chars == "" then
		el.additionalchars = nil
	else
		el.additionalchars = chars
	end
	local at = CUSTOMHUD_CHARSAT[guielements["customhudcharsat"].var]
	if at == "end" then
		el.additionalcharsatend = true
	elseif at == "both" then
		el.additionalcharsatend = "both"
	else
		el.additionalcharsatend = nil
	end

	--a half-typed position ("", "-") keeps the last one
	local x = tonumber(guielements["customhudx"].value)
	local y = tonumber(guielements["customhudy"].value)
	if type(el.position) ~= "table" then
		el.position = {0, 0}
	end
	if x then
		el.position[1] = x
	end
	if y then
		el.position[2] = y
	end

	el.mindigits = tonumber(guielements["customhudmindigits"].value)
	el.maxdigits = tonumber(guielements["customhudmaxdigits"].value)

	local d = guielements["customhuddefault"].value
	local textdefault = (vt == "string" or vt == "text" or vt == "image" or vt == "array")
	if d == "" then
		el.default = nil
	elseif tonumber(d) and not textdefault then
		el.default = tonumber(d)
	else
		el.default = d
	end

	local mode = CUSTOMHUD_ROUNDS[guielements["customhudround"].var]
	local step = tonumber(guielements["customhudstep"].value) or 1
	if mode == "none" then
		if vt == "int" then
			el.round = false --(int rounds down by itself otherwise)
		else
			el.round = nil
		end
	elseif step == 1 then
		if mode == "round" then
			el.round = true
		else
			el.round = mode
		end
	elseif mode == "round" then
		el.round = step
	else
		el.round = {step, mode}
	end

	if guielements["customhudlocal"].var then
		el.localasset = true
	else
		el.localasset = nil
	end
end

local function selectindex(i)
	if #customhud.elements == 0 then
		ED.selected = 0
	else
		ED.selected = math.max(1, math.min(#customhud.elements, i))
	end
	ED.labels = ""
	refreshlabels()
	fillfields()
	ED.justfilled = true
	if textstate == "customhud" then
		customhud_editoractivate()
	end
end

function customhud_selectelement(i)
	selectindex(i)
end

function customhud_addelement()
	local el = {value = "mariocoincount", valuetype = "number", additionalchars = "*", mindigits = 2, position = {16, 16}}
	local insertat = #customhud.elements+1
	if ED.selected > 0 then
		insertat = ED.selected+1
	end
	table.insert(customhud.elements, insertat, el)
	ED.dirty = true
	selectindex(insertat)
end

function customhud_removeelement()
	if ED.selected < 1 then
		return
	end
	table.remove(customhud.elements, ED.selected)
	ED.dirty = true
	selectindex(ED.selected)
end

--elements are drawn in order, so moving one up or down changes what's drawn on top
function customhud_moveelement(dir)
	local i = ED.selected
	local j = i + dir
	if i < 1 or j < 1 or j > #customhud.elements then
		return
	end
	customhud.elements[i], customhud.elements[j] = customhud.elements[j], customhud.elements[i]
	ED.dirty = true
	selectindex(j)
end

function customhud_setreplacedefault(var)
	customhud.replacedefault = (var == true)
	guielements["customhudreplace"].var = customhud.replacedefault
	ED.dirty = true
end

local function dropdownfunc(name)
	return function(i)
		guielements[name].var = i
	end
end

function customhud_togglelocal(var)
	guielements["customhudlocal"].var = (var == true)
end

function customhud_openfolder()
	if not love.filesystem.getInfo(customhud_folder(), "directory") then
		love.filesystem.createDirectory(customhud_folder())
	end
	openfile(customhud_folder())
end

function customhud_refresh()
	local keep = ED.selected
	customhud_load(true)
	ED.dirty = false
	selectindex(keep)
	notice.new("Reloaded custom hud", nil, 2)
end

--builds the fields. editor_load runs it after the other text tabs' elements
function customhud_editorload()
	if customhud.loadedfor ~= customhud_mappackpath() then
		customhud_load()
	end

	--labels go in the left column, the fields after the longest one
	local labelkeys = {"value", "type", "chars", "pos", "digits", "fallback", "round"}
	local longest = 0
	for _, k in ipairs(labelkeys) do
		longest = math.max(longest, utf8.len(TEXT[k] or k))
	end
	local cx = 10 + longest*8 + 6
	ED.cx = cx
	local right = 220 --the left column ends here, the preview column starts at 228

	--element picker: dropdown, then +, x, up and down
	local bx = right-13*4-4
	guielements["customhudelement"] = guielement:new("dropdown", 10, 58, math.floor((bx-4-10-13)/8), customhud_selectelement, 1, "-")
	guielements["customhudadd"] = guielement:new("button", bx, 57, "+", customhud_addelement, 1)
	guielements["customhudadd"].textcolor = {0, 200, 0}
	guielements["customhudremove"] = guielement:new("button", bx+14, 57, "x", customhud_removeelement, 1)
	guielements["customhudremove"].textcolor = {200, 0, 0}
	guielements["customhudup"] = guielement:new("button", bx+28, 57, "↑", customhud_moveelement, 1, {-1})
	guielements["customhuddown"] = guielement:new("button", bx+42, 57, "↓", customhud_moveelement, 1, {1})

	guielements["customhudvalue"] = guielement:new("input", cx, 73, math.max(4, math.floor((right-cx-5)/8)), nil, "", 60)
	guielements["customhudtype"] = guielement:new("dropdown", cx, 88, 6, dropdownfunc("customhudtype"), 1, unpack(CUSTOMHUD_TYPES))
	guielements["customhudalign"] = guielement:new("dropdown", cx+67, 88, 6, dropdownfunc("customhudalign"), 1, unpack(CUSTOMHUD_ALIGNS))
	guielements["customhudchars"] = guielement:new("input", cx, 101, 6, nil, "", 16)
	guielements["customhudcharsat"] = guielement:new("dropdown", cx+58, 102, 5, dropdownfunc("customhudcharsat"), 1, unpack(CUSTOMHUD_CHARSAT))
	guielements["customhudx"] = guielement:new("input", cx, 115, 5, nil, "", 8)
	guielements["customhudy"] = guielement:new("input", cx+58, 115, 5, nil, "", 8)
	guielements["customhudmindigits"] = guielement:new("input", cx, 129, 3, nil, "", 3)
	guielements["customhudmaxdigits"] = guielement:new("input", cx+42, 129, 3, nil, "", 3)
	guielements["customhuddefault"] = guielement:new("input", cx, 143, math.max(4, math.min(16, math.floor((right-cx-5)/8))), nil, "", 30)
	guielements["customhudround"] = guielement:new("dropdown", cx, 158, 5, dropdownfunc("customhudround"), 1, unpack(CUSTOMHUD_ROUNDS))
	guielements["customhudstep"] = guielement:new("input", cx+68, 157, 4, nil, "", 6)
	guielements["customhudlocal"] = guielement:new("checkbox", 10, 173, customhud_togglelocal, false, TEXT["local asset"])

	--right column
	guielements["customhudreplace"] = guielement:new("checkbox", 228, 58, customhud_setreplacedefault, customhud.replacedefault, TEXT["hide default hud"])
	guielements["customhudopenfolder"] = guielement:new("button", 228, 70, TEXT["open folder"], customhud_openfolder, 1)
	guielements["customhudrefresh"] = guielement:new("button", 228, 85, TEXT["refresh data"], customhud_refresh, 1)

	guielements["customhudsave"] = guielement:new("button", 10, 201, TEXT["save hud"], customhud_save, 2)
	guielements["customhudsave"].bordercolor = {255, 0, 0}
	guielements["customhudsave"].bordercolorhigh = {255, 127, 127}

	for name in pairs(guielements) do
		if name:sub(1, 9) == "customhud" and name ~= "customhudtexttab" then
			guielements[name].active = false
		end
	end

	--the preview: the whole screen, as big as fits
	ED.ps = math.min(ED.pw/(width*16), 81/(height*16))
	ED.ph = height*16*ED.ps
	ED.dragging = false
	ED.selected = math.min(math.max(ED.selected, 1), #customhud.elements)
	ED.labels = ""
	refreshlabels()
	fillfields()
	ED.justfilled = true
end

--texttabtab runs this when the custom hud tab opens (everything else was switched off before it)
function customhud_editoractivate()
	local has = (ED.selected > 0 and selectedelement() ~= nil)
	guielements["customhudelement"].active = has
	guielements["customhudadd"].active = true
	guielements["customhudremove"].active = has
	guielements["customhudup"].active = has and ED.selected > 1
	guielements["customhuddown"].active = has and ED.selected < #customhud.elements
	for _, name in ipairs({"customhudvalue", "customhudtype", "customhudalign", "customhudchars", "customhudcharsat", "customhudx", "customhudy",
		"customhudmindigits", "customhudmaxdigits", "customhuddefault", "customhudround", "customhudstep", "customhudlocal"}) do
		guielements[name].active = has
	end
	guielements["customhudreplace"].active = true
	guielements["customhudreplace"].var = customhud.replacedefault
	guielements["customhudopenfolder"].active = true
	guielements["customhudrefresh"].active = true
	guielements["customhudsave"].active = true
	guielements["savecustomtext"].active = false
end

local function previewtohud(mx, my)
	return (mx/scale - ED.px)/ED.ps, (my/scale - ED.py)/ED.ps
end

local function inpreview(mx, my)
	local x, y = mx/scale, my/scale
	return x >= ED.px and y >= ED.py and x < ED.px+ED.pw and y < ED.py+ED.ph
end

local function tabopen()
	return editormode and editormenuopen and editorstate == "custom" and customtabstate == "text" and textstate == "customhud"
end

--moves the selected element to where the preview was clicked
local function moveto(mx, my)
	local el = selectedelement()
	if not el then
		return
	end
	local x, y = previewtohud(mx, my)
	x = math.max(0, math.min(width*16, math.floor(x+0.5)))
	y = math.max(0, math.min(height*16, math.floor(y+0.5)))
	local oldx, oldy = 0, 0
	if type(el.position) == "table" then
		oldx, oldy = tonumber(el.position[1]) or 0, tonumber(el.position[2]) or 0
	end
	--a position counted from the right or bottom stays that way
	if oldx < 0 then
		x = x - width*16
	end
	if oldy < 0 then
		y = y - height*16
	end
	el.position = {x, y}
	setinput("customhudx", numtext(x))
	setinput("customhudy", numtext(y))
	ED.dirty = true
end

--editor_mousepressed runs this first: true when the click was used
function customhud_editormousepressed(x, y, button)
	if button ~= "l" or not tabopen() then
		return false
	end
	if not editor_gui_interaction_enabled() or guielement.getopendropdown() then
		return false
	end
	if not inpreview(x, y) or not selectedelement() then
		return false
	end
	ED.dragging = true
	moveto(x, y)
	return true
end

function customhud_editorupdate(dt)
	if not tabopen() then
		ED.dragging = false
		return
	end
	local el = selectedelement()
	if not el then
		return
	end
	if ED.dragging then
		if love.mouse.isDown("l") then
			local mx, my = love.mouse.getPosition()
			moveto(mx, my)
		else
			ED.dragging = false
		end
		return
	end
	local before = customhud_encodeelement(el)
	readfields()
	if ED.justfilled then
		--the first read after filling the fields only tidies the element up (an "integer" becomes "int" and so on)
		ED.justfilled = false
		refreshlabels()
	elseif customhud_encodeelement(el) ~= before then
		ED.dirty = true
		refreshlabels()
	end
	guielements["customhudup"].active = ED.selected > 1
	guielements["customhuddown"].active = ED.selected < #customhud.elements
end

--a .png dropped on the tab goes into the hud folder: it replaces the selected image element's picture, or becomes a new one
function customhud_filedropped(file)
	local ok, d = pcall(love.image.newImageData, file)
	if not ok then
		notice.new("couldn't read that image", notice.red, 2)
		return
	end
	local name = file:getFilename():gsub("\\", "/"):match("([^/]+)$") or "image.png"
	name = imagename(name:gsub("%.[^%.]+$", ""))
	if not love.filesystem.getInfo(customhud_folder(), "directory") then
		love.filesystem.createDirectory(customhud_folder())
	end
	d:encode("png", customhud_folder() .. "/" .. name .. ".png")
	customhud.images["local:" .. name] = nil
	customhud.quadcache["local:" .. name] = nil

	local el = selectedelement()
	if not (el and tostring(el.valuetype):lower() == "image") then
		el = {position = {16, 16}}
		local insertat = #customhud.elements+1
		if ED.selected > 0 then
			insertat = ED.selected+1
		end
		table.insert(customhud.elements, insertat, el)
		ED.selected = insertat
	end
	el.value = name
	el.valuetype = "image"
	el.localasset = true
	ED.dirty = true
	selectindex(ED.selected)
	notice.new("Added " .. name .. ".png to the hud folder", nil, 2)
end

local function label(key, x, y)
	properprintF(TEXT[key] or key, x*scale, y*scale)
end

function customhud_editordraw()
	local cx = ED.cx or 70
	local has = selectedelement() ~= nil

	guielements["customhudadd"]:draw()
	guielements["customhudremove"]:draw()
	guielements["customhudup"]:draw()
	guielements["customhuddown"]:draw()

	if has then
		guielements["customhudelement"]:draw()
		love.graphics.setColor(255, 255, 255)
		label("value", 10, 75)
		label("type", 10, 90)
		label("chars", 10, 103)
		label("pos", 10, 117)
		label("digits", 10, 131)
		properprintF("-", (cx+31)*scale, 131*scale)
		label("fallback", 10, 145)
		label("round", 10, 160)
		properprintF("*", (cx+58)*scale, 160*scale)

		guielements["customhudvalue"]:draw()
		guielements["customhudchars"]:draw()
		guielements["customhudx"]:draw()
		guielements["customhudy"]:draw()
		guielements["customhudmindigits"]:draw()
		guielements["customhudmaxdigits"]:draw()
		guielements["customhuddefault"]:draw()
		guielements["customhudstep"]:draw()
		guielements["customhudlocal"]:draw()
		--dropdowns last, so a closed one never sits under an input
		guielements["customhudround"]:draw()
		guielements["customhudcharsat"]:draw()
		guielements["customhudalign"]:draw()
		guielements["customhudtype"]:draw()
	else
		love.graphics.setColor(127, 127, 127)
		properprintF(TEXT["no elements yet:\npress + to add one"], 10*scale, 75*scale)
	end

	guielements["customhudreplace"]:draw()
	guielements["customhudopenfolder"]:draw()
	guielements["customhudrefresh"]:draw()
	guielements["customhudsave"]:draw()

	--preview
	love.graphics.setColor(255, 255, 255)
	properprintF(TEXT["preview"], ED.px*scale, (ED.py-10)*scale)
	love.graphics.rectangle("fill", (ED.px-1)*scale, (ED.py-1)*scale, (ED.pw+2)*scale, (ED.ph+2)*scale)
	love.graphics.setScissor(ED.px*scale, ED.py*scale, ED.pw*scale, ED.ph*scale)
	love.graphics.push()
	love.graphics.translate(ED.px*scale, ED.py*scale)
	love.graphics.scale(ED.ps, ED.ps)
	local bg = {92, 148, 252}
	if backgroundcolor and background and backgroundcolor[background] then
		bg = backgroundcolor[background]
	end
	love.graphics.setColor(bg)
	love.graphics.rectangle("fill", 0, 0, width*16*scale, height*16*scale)
	if hudvisible then
		love.graphics.push()
		drawHUD()
		love.graphics.pop()
	end
	--the selected element blinks a frame around itself
	local el = selectedelement()
	if el and el._bounds and math.floor(love.timer.getTime()*3) % 2 == 0 then
		local b = el._bounds
		love.graphics.setColor(255, 0, 0)
		love.graphics.setLineWidth(scale/ED.ps)
		love.graphics.rectangle("line", (b[1]-1)*scale, (b[2]-1)*scale, (b[3]+2)*scale, (b[4]+2)*scale)
		love.graphics.setLineWidth(1)
	end
	love.graphics.pop()
	love.graphics.setScissor()

	love.graphics.setColor(127, 127, 127)
	properprintF(TEXT["click to move it,\ndrop .png to add"], ED.px*scale, (ED.py+ED.ph+4)*scale)
	if ED.dirty then
		love.graphics.setColor(255, 127, 127)
		properprintF("*", (guielements["customhudsave"].x+guielements["customhudsave"].width+12)*scale, 205*scale)
	end
	love.graphics.setColor(255, 255, 255)
end