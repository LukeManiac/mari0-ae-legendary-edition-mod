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
--  valueoffset           numbers only: changes the value before it's rounded and shown. 2.5 adds 2.5. ["multiply", 2],
--                        ["subtract", 1], ["divide", 4], ["mod", 10], ["pow", 2], ["min", 99] and ["max", 0] use the
--                        amount, and "reverse" (times -1), "abs" and "sqrt" need none. Never used on default
--  valuetype             "number", "string", "text", "array", "dictionary" or "image". Left out: worked out from the value.
--                        (older files' "int", "integer" and "float" are turned into "number" when they load)
--  prefix                put before the value text, like the "*" before the coin count
--  suffix                put after the value text
--                        (older files' additionalchars and additionalcharsatend are turned into these when they load)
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
--  separator             arrays and dictionaries: what goes between the items (" " by default)
--  keyseparator          dictionaries only: what goes between a key and its value (":" by default)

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

CUSTOMHUD_TYPES = {"auto", "number", "string", "text", "array", "dictionary", "image"}
--what the type dropdown shows while it's closed (it's too narrow for "dictionary"). The open list shows the full names
CUSTOMHUD_TYPESHORT = {"auto", "number", "string", "text", "array", "dict", "image"}
CUSTOMHUD_ALIGNS = {"left", "center", "right"}
CUSTOMHUD_ROUNDS = {"none", "round", "floor", "ceil"}

--the order fields are written in, so the file stays easy to read
local FIELDORDER = {"value", "valueoffset", "valuetype", "prefix", "suffix", "localasset", "position",
	"mindigits", "maxdigits", "default", "round", "align", "anchor", "color", "size", "outline", "showif", "separator", "keyseparator"}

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

--older types that are just "number" now. customhud_migratetype turns them into it when the layout loads
local OLDNUMERICTYPES = {int = true, integer = true, float = true}

CUSTOMHUD_OFFSETS = {"none", "add", "subtract", "multiply", "divide", "reverse", "abs", "sqrt", "mod", "pow", "min", "max"}
local UNARYOFFSETS = {reverse = true, abs = true, sqrt = true} --(these don't use an amount)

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
				customhud_migratechars(el)
				customhud_migratetype(el)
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

local function applyround(n, r)
	local mode, step = customhud_roundspec(r)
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

--whether an offset method works without an amount
function customhud_offsetunary(method)
	return UNARYOFFSETS[method] == true
end

--the valueoffset setting as a method and an amount: 2.5 -> "add", 2.5. "abs" -> "abs", nil.
--["multiply", 2] (or [2, "multiply"]) -> "multiply", 2
function customhud_offsetspec(o)
	if type(o) == "number" then
		return "add", o
	elseif type(o) == "string" then
		return o:lower(), nil
	elseif type(o) == "table" then
		local method, amount
		for _, v in ipairs(o) do
			if type(v) == "string" then
				method = v:lower()
			elseif type(v) == "number" then
				amount = v
			end
		end
		return method, amount
	end
	return nil, nil
end

--a number with valueoffset done to it. Mod is Lua's (the result has the amount's sign), min and max keep the value
--from going over or under the amount: ["min", 99] shows 99 at most, ["max", 0] shows 0 at least
function customhud_applyoffset(n, o)
	local method, amount = customhud_offsetspec(o)
	if not method or method == "none" then
		return n
	end
	if method == "reverse" then
		return -n
	elseif method == "abs" then
		return math.abs(n)
	elseif method == "sqrt" then
		return math.sqrt(n)
	end
	if not amount then
		return n --(a method that needs an amount, without one)
	end
	if method == "add" then
		return n + amount
	elseif method == "subtract" then
		return n - amount
	elseif method == "multiply" then
		return n * amount
	elseif method == "divide" then
		return n / amount
	elseif method == "mod" then
		return n % amount
	elseif method == "pow" then
		return n ^ amount
	elseif method == "min" then
		return math.min(n, amount)
	elseif method == "max" then
		return math.max(n, amount)
	end
	return n
end

local function finite(n)
	return n == n and n ~= math.huge and n ~= -math.huge
end

--offset is the element's valueoffset when n is the real value (it's never used on the default). A result that isn't a
--real number (dividing by 0, the square root of a negative number...) gives nil, so the default shows instead
local function formatnumber(el, n, offset)
	if offset ~= nil then
		n = customhud_applyoffset(n, offset)
		if not finite(n) then
			return nil
		end
	end
	n = applyround(n, el.round)
	return customhud_numbertostring(n, el.mindigits, el.maxdigits)
end

--what goes between an array's or a dictionary's items
local function itemseparator(el)
	if el.separator ~= nil then
		return tostring(el.separator)
	end
	return " "
end

--a dictionary's keys in a fixed order: numbers first, smallest first, then names alphabetically
local function dictionaryorder(a, b)
	local ta, tb = type(a), type(b)
	if ta ~= tb then
		return ta == "number"
	end
	if ta == "number" then
		return a < b
	end
	return a:lower() < b:lower()
end

--a value of any type as text, following the element's valuetype
local function formatvalue(el, v, offset)
	local vt = el.valuetype
	if vt then
		vt = tostring(vt):lower()
	end
	if vt == "number" then
		local n = tonumber(v)
		if n then
			return formatnumber(el, n, offset)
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
				local s = formatnumber(el, item, offset)
				if s then
					table.insert(parts, s)
				end
			elseif type(item) ~= "table" then
				table.insert(parts, tostring(item))
			end
		end
		return table.concat(parts, itemseparator(el))
	elseif vt == "dictionary" then
		if type(v) ~= "table" then
			return nil
		end
		local keysep = ":"
		if el.keyseparator ~= nil then
			keysep = tostring(el.keyseparator)
		end
		local keys = {}
		for k, item in pairs(v) do
			local tk, ti = type(k), type(item)
			if (tk == "number" or tk == "string") and (ti == "number" or ti == "string" or ti == "boolean") then
				keys[#keys+1] = k
			end
		end
		table.sort(keys, dictionaryorder)
		local parts = {}
		for _, k in ipairs(keys) do
			local item = v[k]
			local s
			if type(item) == "number" then
				s = formatnumber(el, item, offset)
			else
				s = tostring(item)
			end
			if s then
				table.insert(parts, tostring(k) .. keysep .. s)
			end
		end
		return table.concat(parts, itemseparator(el))
	end
	--auto: lists are arrays, other tables are dictionaries
	if type(v) == "number" then
		return formatnumber(el, v, offset)
	elseif type(v) == "table" then
		local copy = {}
		for k, w in pairs(el) do
			copy[k] = w
		end
		if isarray(v) then
			copy.valuetype = "array"
		else
			copy.valuetype = "dictionary"
		end
		return formatvalue(copy, v, offset)
	end
	return tostring(v)
end

--puts the element's prefix and suffix around its text
local function addchars(el, s)
	if el.prefix ~= nil then
		s = tostring(el.prefix) .. s
	end
	if el.suffix ~= nil then
		s = s .. tostring(el.suffix)
	end
	return s
end

--older files used additionalchars (and additionalcharsatend: true for the end, "both" for both ends) where they now
--use prefix and suffix. They're turned into those as the layout loads, so the next save writes the new names
function customhud_migratechars(el)
	local chars = el.additionalchars
	local at = el.additionalcharsatend
	el.additionalchars = nil
	el.additionalcharsatend = nil
	if chars == nil or chars == "" then
		return
	end
	chars = tostring(chars)
	local atstart, atend = true, false
	if at == "both" then
		atend = true
	elseif at == true or at == "end" then
		atstart, atend = false, true
	end
	if atstart then
		el.prefix = tostring(el.prefix or "") .. chars
	end
	if atend then
		el.suffix = chars .. tostring(el.suffix or "")
	end
end

--older files used "int", "integer" and "float" as types. They're all "number" now: "float" already was one, and an
--int rounded down by itself, so it becomes a number with "round": "floor" (unless it already had a round of its own)
function customhud_migratetype(el)
	if el.valuetype == nil then
		return
	end
	local vt = tostring(el.valuetype):lower()
	if not OLDNUMERICTYPES[vt] then
		return
	end
	if vt ~= "float" and (el.round == nil or el.round == false) then
		el.round = "floor"
	end
	el.valuetype = "number"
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
			s = formatvalue(el, v, el.valueoffset)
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
local INPUTS = {"customhudvalue", "customhudoffset", "customhudprefix", "customhudsuffix", "customhudx", "customhudy", "customhudmindigits", "customhudmaxdigits", "customhuddefault", "customhudstep"}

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

--the key syntax the value field uses: var[n1][n2][n3], saved as ["var", n1, n2, n3]. A part is a number when it
--looks like one and a name otherwise. Quotes make it a name whatever it looks like: var["1"] is the name "1"
local function keypart(s)
	s = s:match("^%s*(.-)%s*$")
	local quoted = s:match('^"(.*)"$') or s:match("^'(.*)'$")
	if quoted then
		return quoted
	end
	return tonumber(s) or s
end

--scans "var[a][b][c": gives the root ("var"), the finished parts ({a, b}), the text of a last bracket that isn't
--closed yet ("c", or nil when every bracket is closed) and whether it's written right
function customhud_scankey(text)
	local root, rest = text:match("^%s*([^%[%]]-)%s*(%[.*)$")
	if not root then
		root = text:match("^%s*(.-)%s*$")
		return root, {}, nil, not root:find("[%[%]]")
	end
	local parts = {}
	local i = 1
	while i <= #rest do
		local c = rest:sub(i, i)
		if c:match("%s") then
			i = i + 1
		elseif c ~= "[" then
			return root, parts, nil, false --(something between the brackets)
		else
			local bodystart = i + 1
			local k = bodystart
			while rest:sub(k, k) ~= "" and rest:sub(k, k):match("%s") do
				k = k + 1
			end
			local quote = rest:sub(k, k)
			local close
			if quote == '"' or quote == "'" then
				local quoteend = rest:find(quote, k+1, true)
				if not quoteend then
					return root, parts, rest:sub(bodystart), true
				end
				close = rest:find("]", quoteend+1, true)
			else
				close = rest:find("]", bodystart, true)
			end
			if not close then
				return root, parts, rest:sub(bodystart), true
			end
			local part = rest:sub(bodystart, close-1)
			if part:match("^%s*$") then
				return root, parts, nil, false --(an empty [])
			end
			table.insert(parts, keypart(part))
			i = close + 1
		end
	end
	return root, parts, nil, true
end

--one part as the value field shows it: numbers as they are, names in quotes only when they need them
local function parttext(p)
	if type(p) == "number" then
		return customhud_numbertostring(p)
	end
	p = tostring(p)
	if p == "" or tonumber(p) or p:find("[%[%]\"']") or p:match("^%s") or p:match("%s$") then
		if p:find('"') then
			return "'" .. p .. "'"
		end
		return '"' .. p .. '"'
	end
	return p
end

--{"objects", "player", 1, "key"} -> objects[player][1][key]
function customhud_keytext(path)
	local s = tostring(path[1])
	for i = 2, #path do
		s = s .. "[" .. parttext(path[i]) .. "]"
	end
	return s
end

local function valuetext(el)
	local v = el.value
	if type(v) == "table" then
		if #v == 0 then
			return ""
		end
		return customhud_keytext(v)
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
	local offsetmethod, offsetamount = customhud_offsetspec(el.valueoffset)
	guielements["customhudoffsetmethod"].var = indexof(CUSTOMHUD_OFFSETS, offsetmethod or "none", 1)
	setinput("customhudoffset", numtext(offsetamount))
	local vt = "auto"
	if el.valuetype then
		vt = tostring(el.valuetype):lower()
	end
	guielements["customhudtype"].var = indexof(CUSTOMHUD_TYPES, vt, 1)
	guielements["customhudalign"].var = indexof(CUSTOMHUD_ALIGNS, el.align, 1)
	if el.prefix ~= nil then
		setinput("customhudprefix", tostring(el.prefix))
	else
		setinput("customhudprefix", "")
	end
	if el.suffix ~= nil then
		setinput("customhudsuffix", tostring(el.suffix))
	else
		setinput("customhudsuffix", "")
	end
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

--the value field as a value: "[mariolives, 1]" (or "mariolives,1") is an indexed key, {"mariolives", 1}.
--A bracket that isn't closed yet, spaces and quotes around the parts are all fine
--the value field as a value. var[n1][n2][n3] is the indexed key {"var", n1, n2, n3}. A bracket that isn't closed yet
--(while typing) is left out. The older ways still work: "[mariolives, 1]", "mariolives,1" and "objects.player.1.key"
local function parsevalue(s, vt)
	if vt == "image" or vt == "text" then
		return s
	end
	local trimmed = s:match("^%s*(.-)%s*$")
	local bracket = (trimmed:sub(1, 1) == "[")
	if not bracket and trimmed:find("%[") then
		local root, parts, open, ok = customhud_scankey(trimmed)
		if not ok or root == "" then
			return s
		end
		if #parts == 0 then
			return root
		end
		local path = {tonumber(root) or root}
		for _, p in ipairs(parts) do
			path[#path+1] = p
		end
		return path
	end
	if not bracket and not trimmed:find(",") then
		return s
	end
	local inner = trimmed
	if bracket then
		inner = inner:sub(2)
		if inner:sub(-1) == "]" then
			inner = inner:sub(1, -2)
		end
	end
	local path = {}
	for part in inner:gmatch("[^,]+") do
		part = part:match("^%s*(.-)%s*$")
		local quoted = part:match('^"(.*)"$') or part:match("^'(.*)'$")
		if quoted then
			table.insert(path, quoted) --a quoted part is always a name, even "1"
		elseif part ~= "" then
			table.insert(path, tonumber(part) or part)
		end
	end
	if #path == 1 and type(path[1]) == "string" then
		return path[1] --"[marioscore]" is just marioscore
	end
	return path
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

	--the offset: add is saved as just its amount (2.5), reverse, abs and sqrt as their name ("abs"), the rest as
	--["multiply", 2]. A half-typed amount ("-", ".") keeps the last one
	local method = CUSTOMHUD_OFFSETS[guielements["customhudoffsetmethod"].var]
	local amounttext = guielements["customhudoffset"].value
	local amount = tonumber(amounttext)
	if amount == nil and not amounttext:match("^%s*$") then
		local _, oldamount = customhud_offsetspec(el.valueoffset)
		amount = oldamount
	end
	if method == "none" then
		el.valueoffset = nil
	elseif customhud_offsetunary(method) then
		el.valueoffset = method
	elseif amount == nil then
		el.valueoffset = method --(no amount yet: does nothing until there is one)
	elseif method == "add" then
		el.valueoffset = amount
	else
		el.valueoffset = {method, amount}
	end

	local align = CUSTOMHUD_ALIGNS[guielements["customhudalign"].var]
	if align == "left" then
		el.align = nil
	else
		el.align = align
	end

	local prefix = guielements["customhudprefix"].value
	if prefix == "" then
		el.prefix = nil
	else
		el.prefix = prefix
	end
	local suffix = guielements["customhudsuffix"].value
	if suffix == "" then
		el.suffix = nil
	else
		el.suffix = suffix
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
	local textdefault = (vt == "string" or vt == "text" or vt == "image" or vt == "array" or vt == "dictionary")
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
		el.round = nil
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
	local el = {value = "mariocoincount", valuetype = "number", prefix = "*", mindigits = 2, position = {16, 16}}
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
	local labelkeys = {"value", "offset", "type", "prefix", "suffix", "pos", "digits", "fallback", "round"}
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
	--the offset (numbers only, see customhud_offsetavailable): how, then the amount for the ways that use one
	guielements["customhudoffsetmethod"] = guielement:new("dropdown", cx, 88, 8, dropdownfunc("customhudoffsetmethod"), 1, unpack(CUSTOMHUD_OFFSETS))
	guielements["customhudoffset"] = guielement:new("input", cx+82, 87, 5, nil, "", 12)
	guielements["customhudtype"] = guielement:new("dropdown", cx, 102, 6, dropdownfunc("customhudtype"), 1, unpack(CUSTOMHUD_TYPES))
	--too narrow for "dictionary": it shows "dict" while closed, and the open list is wide enough for the full names
	guielements["customhudtype"].displayentries = CUSTOMHUD_TYPESHORT
	guielements["customhudtype"].wideopen = false
	guielements["customhudalign"] = guielement:new("dropdown", cx+67, 102, 6, dropdownfunc("customhudalign"), 1, unpack(CUSTOMHUD_ALIGNS))
	local affixwidth = math.max(4, math.min(16, math.floor((right-cx-5)/8)))
	guielements["customhudprefix"] = guielement:new("input", cx, 115, affixwidth, nil, "", 16)
	guielements["customhudsuffix"] = guielement:new("input", cx, 129, affixwidth, nil, "", 16)
	guielements["customhudx"] = guielement:new("input", cx, 143, 5, nil, "", 8)
	guielements["customhudy"] = guielement:new("input", cx+58, 143, 5, nil, "", 8)
	guielements["customhudmindigits"] = guielement:new("input", cx, 157, 3, nil, "", 3)
	guielements["customhudmaxdigits"] = guielement:new("input", cx+42, 157, 3, nil, "", 3)
	guielements["customhuddefault"] = guielement:new("input", cx, 171, math.max(4, math.min(16, math.floor((right-cx-5)/8))), nil, "", 30)
	guielements["customhudround"] = guielement:new("dropdown", cx, 186, 5, dropdownfunc("customhudround"), 1, unpack(CUSTOMHUD_ROUNDS))
	guielements["customhudround"].dropup = true --(near the bottom of the panel: its list opens upwards)
	guielements["customhudstep"] = guielement:new("input", cx+68, 185, 4, nil, "", 6)

	--right column
	guielements["customhudreplace"] = guielement:new("checkbox", 228, 58, customhud_setreplacedefault, customhud.replacedefault, TEXT["hide default hud"])
	guielements["customhudopenfolder"] = guielement:new("button", 228, 70, TEXT["open folder"], customhud_openfolder, 1)
	guielements["customhudrefresh"] = guielement:new("button", 228, 85, TEXT["refresh data"], customhud_refresh, 1)

	guielements["customhudsave"] = guielement:new("button", 10, 201, TEXT["save hud"], customhud_save, 2)
	guielements["customhudsave"].bordercolor = {255, 0, 0}
	guielements["customhudsave"].bordercolorhigh = {255, 127, 127}
	--local asset sits next to save hud, after the red * that marks unsaved changes
	local save = guielements["customhudsave"]
	guielements["customhudlocal"] = guielement:new("checkbox", save.x+save.width+7+16, 204, customhud_togglelocal, false, TEXT["local asset"])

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

--whether the offset field can be used: only numbers have an offset, so not with the string, text and image types
function customhud_offsetavailable()
	local vt = CUSTOMHUD_TYPES[guielements["customhudtype"].var]
	if vt == "string" or vt == "text" or vt == "image" then
		return false
	end
	return true
end

--whether the offset's amount field is used: not with none, reverse, abs or sqrt
function customhud_offsetamountused()
	local method = CUSTOMHUD_OFFSETS[guielements["customhudoffsetmethod"].var]
	return method ~= "none" and not customhud_offsetunary(method)
end

CUSTOMHUD_TYPEWIDTH = 6 --the type dropdown's width while closed, in characters
CUSTOMHUD_TYPEOPENWIDTH = 10 --and while open, so "dictionary" fits

--the type dropdown widens while its list is open (or closing), to the right over the align dropdown, and goes back
--to its own width, showing the short names, once the list has closed
local function updatetypewidth()
	local d = guielements["customhudtype"]
	if not d then
		return
	end
	local open = d.extended or d:getlistprogress() > 0
	if open ~= d.wideopen then
		d.wideopen = open
		if open then
			d.width, d.displayentries = CUSTOMHUD_TYPEOPENWIDTH, nil
		else
			d.width, d.displayentries = CUSTOMHUD_TYPEWIDTH, CUSTOMHUD_TYPESHORT
		end
		d:updatePos()
	end
end

--switches the offset fields on and off with the type and the method (they can change at any time)
local function updateoffsetfields(has)
	local available = has and customhud_offsetavailable()
	local method = guielements["customhudoffsetmethod"]
	local amount = guielements["customhudoffset"]
	method.active = available
	if not available and method.extended then
		method:close()
	end
	amount.active = available and customhud_offsetamountused()
	if not amount.active and amount.inputting then
		amount.inputting = false
		typingintextinput = false
	end
end

--texttabtab runs this when the custom hud tab opens (everything else was switched off before it)
function customhud_editoractivate()
	local has = (ED.selected > 0 and selectedelement() ~= nil)
	guielements["customhudelement"].active = has
	guielements["customhudadd"].active = true
	guielements["customhudremove"].active = has
	guielements["customhudup"].active = has and ED.selected > 1
	guielements["customhuddown"].active = has and ED.selected < #customhud.elements
	for _, name in ipairs({"customhudvalue", "customhudtype", "customhudalign", "customhudprefix", "customhudsuffix", "customhudx", "customhudy",
		"customhudmindigits", "customhudmaxdigits", "customhuddefault", "customhudround", "customhudstep", "customhudlocal"}) do
		guielements[name].active = has
	end
	updateoffsetfields(has)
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

--the value field's suggestion list (defined with the autocomplete, further down)
local acrowat, acupdate, acwheel, acbarclick

--editor_mousepressed runs this first: true when the click was used
function customhud_editormousepressed(x, y, button)
	if not tabopen() then
		return false
	end
	--the mouse wheel scrolls the suggestions while it's over them
	if (button == "wu" or button == "wd") and editor_gui_interaction_enabled() then
		local dir = 1
		if button == "wu" then
			dir = -1
		end
		if acwheel(x, y, dir) then
			ignoregui = true
			return true
		end
		return false
	end
	if button ~= "l" then
		return false
	end
	if not editor_gui_interaction_enabled() or guielement.getopendropdown() then
		return false
	end
	--a click on the suggestions' scroll bar grabs it, and the value field keeps typing
	if acbarclick(x, y) then
		ignoregui = true
		return true
	end
	--a click on a suggestion puts it in, and the value field keeps typing
	local row = acrowat(x, y)
	if row then
		customhud_autocompleteaccept(row)
		ignoregui = true
		return true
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
		ED.ac.open = false --(the suggestion list, see the autocomplete further down)
		return
	end
	acupdate(dt)
	updatetypewidth()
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
		--the first read after filling the fields only tidies the element up (a type in capitals becomes lowercase and so on)
		ED.justfilled = false
		refreshlabels()
	elseif customhud_encodeelement(el) ~= before then
		ED.dirty = true
		refreshlabels()
	end
	guielements["customhudup"].active = ED.selected > 1
	guielements["customhuddown"].active = ED.selected < #customhud.elements
	updateoffsetfields(true)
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

------------------------------------------------------------
-- course maker: autocomplete for the value field
------------------------------------------------------------

CUSTOMHUD_AUTOCOMPLETE_ROWS = 8 --at most this many suggestions show at once, the rest scroll

ED.ac = {items = {}, sel = 1, scroll = 0, keyed = false, dismissed = false, key = false, open = false, hover = false}
local AC = ED.ac

local DATATYPES = {number = true, string = true, boolean = true, table = true}

--whether a table at the root of _G holds anything a HUD can show (classes and libraries only hold functions)
local function hasdata(t)
	if getmetatable(t) then
		return false
	end
	local n = 0
	for _, v in pairs(t) do
		local tv = type(v)
		if tv == "number" or tv == "string" or tv == "boolean" or (tv == "table" and not getmetatable(v)) then
			return true
		end
		n = n + 1
		if n > 64 then
			return false
		end
	end
	return false
end

--the names a value can start with: the hud keys, then every variable in the game that holds data.
--Worked out again at most once a second
local rootcache, rootcachetime = nil, -10
local function rootnames()
	local now = love.timer.getTime()
	if rootcache and now - rootcachetime < 1 then
		return rootcache
	end
	local names = {}
	for k in pairs(COMPUTED) do
		names[#names+1] = k
	end
	for k, v in pairs(_G) do
		if type(k) == "string" and k:match("^[%a_][%w_]*$") and not COMPUTED[k] then
			local tv = type(v)
			if tv == "number" or tv == "string" or tv == "boolean" or (tv == "table" and hasdata(v)) then
				names[#names+1] = k
			end
		end
	end
	rootcache, rootcachetime = names, now
	return names
end

--the keys of a table a HUD can show: every index of a list, and names that hold data
local function tablekeys(t)
	local keys = {}
	local n = #t
	for i = 1, math.min(n, 256) do
		keys[#keys+1] = i
	end
	for k, v in pairs(t) do
		if DATATYPES[type(v)] then
			if type(k) == "string" and k:sub(1, 1) ~= "_" then
				keys[#keys+1] = k
			elseif type(k) == "number" and (k < 1 or k > n or k ~= math.floor(k)) then
				keys[#keys+1] = k
			end
		end
	end
	return keys
end

--a short look at a value, shown in grey next to a suggestion
local function preview(v)
	local tv = type(v)
	if tv == "number" then
		return customhud_numbertostring(v)
	elseif tv == "string" then
		return '"' .. v .. '"'
	elseif tv == "boolean" then
		return tostring(v)
	elseif tv == "table" then
		if #v > 0 then
			return "[" .. #v .. "]"
		end
		return "{}"
	end
	return ""
end

--picture names for the image type: the hud folder, or the game's graphics
local function imagenames(localasset)
	local folders
	if localasset then
		folders = {customhud_folder()}
	else
		folders = {"graphics/" .. graphicspack, "graphics"}
	end
	local names, seen = {}, {}
	for _, folder in ipairs(folders) do
		if love.filesystem.getInfo(folder, "directory") then
			for _, f in ipairs(love.filesystem.getDirectoryItems(folder)) do
				if f:lower():sub(-4) == ".png" then
					local n = f:sub(1, -5)
					if not seen[n] then
						seen[n] = true
						names[#names+1] = n
					end
				end
			end
		end
	end
	return names
end

local function sortkeys(a, b)
	local ta, tb = type(a), type(b)
	if ta ~= tb then
		return ta == "number" --indexes first
	end
	if ta == "number" then
		return a < b
	end
	return a:lower() < b:lower()
end

--what's being typed and what it can become: {done = the finished key, partial = the text being typed}, or nil when
--there's nothing to suggest. "objects[player][1][k" -> {"objects", "player", 1}, "k". "mariol" -> {}, "mariol"
local function typedkey(text)
	local trimmed = text:match("^%s*(.-)$")
	if not trimmed:find("[%[%]]") then
		if trimmed:find("[,%.%s]") then
			return nil --(a dotted or comma key: no suggestions)
		end
		return {}, trimmed
	end
	local root, parts, open, ok = customhud_scankey(trimmed)
	if not ok or open == nil or root == "" then
		return nil --(closed, or not a key)
	end
	local done = {root}
	for _, p in ipairs(parts) do
		done[#done+1] = p
	end
	local partial = open:match("^%s*(.-)$"):gsub("^[\"']", "")
	return done, partial
end

--works out the suggestions for the field's text: names starting with what's typed first, then (from 2 letters on)
--ones that have it anywhere in them
local function suggestions(text, vt, localasset)
	local items = {}
	if vt == "text" then
		return items
	end
	local keys, done, partial
	if vt == "image" then
		keys = imagenames(localasset)
		done, partial = nil, text:match("^%s*(.-)%s*$")
	else
		done, partial = typedkey(text)
		if not done then
			return items
		end
		if #done == 0 then
			if partial == "" then
				return items --(every variable in the game is too many to be any help)
			end
			keys = rootnames()
		else
			local t = customhud_lookup(done)
			if type(t) ~= "table" then
				return items
			end
			keys = tablekeys(t)
		end
	end
	local sorted = {}
	for i, k in ipairs(keys) do
		sorted[i] = k
	end
	table.sort(sorted, sortkeys)
	local typed = partial:lower()
	local starts, contains = {}, {}
	for _, k in ipairs(sorted) do
		local ks = tostring(k)
		local kl = ks:lower()
		local item = {key = k, text = ks, done = done}
		if kl == typed then
			--already typed in full: only worth offering when there's more to go into
			if done and #done == 0 and type(customhud_lookup(k)) == "table" then
				starts[#starts+1] = item
			end
		elseif kl:sub(1, #typed) == typed then
			starts[#starts+1] = item
		elseif #typed >= 2 and kl:find(typed, 1, true) then
			contains[#contains+1] = item
		end
	end
	for _, item in ipairs(contains) do
		starts[#starts+1] = item
	end
	return starts
end

--the path a suggestion leads to
local function itempath(item)
	local path = {}
	for _, p in ipairs(item.done) do
		path[#path+1] = p
	end
	path[#path+1] = item.key
	return path
end

--the field with a suggestion put in: var[n1][n2]. One that leads to a table gets a "[" after it, so its keys come up next
local function applysuggestion(item)
	if not item.done then
		return item.text --(an image name)
	end
	local path = itempath(item)
	local s = customhud_keytext(path)
	if type(customhud_lookup(path)) == "table" then
		s = s .. "["
	end
	return s
end

local function valueinput()
	return guielements["customhudvalue"]
end

local AC_ROWH = 10 --a suggestion's height, in game pixels
local AC_BARW = 8 --room on the right for the scroll bar, when there are more suggestions than rows

local function rowcount()
	return math.min(#AC.items, CUSTOMHUD_AUTOCOMPLETE_ROWS)
end

--whether the list has more suggestions than rows, so it scrolls and has a scroll bar
local function hasbar()
	return #AC.items > CUSTOMHUD_AUTOCOMPLETE_ROWS
end

--how far the list can scroll, in game pixels
local function scrollrange()
	return math.max(0, (#AC.items - rowcount())*AC_ROWH)
end

--where the list sits, in game pixels: right under the value field, as wide as it
local function acbox(count)
	local e = valueinput()
	local x, y = e.x, e.y + 14
	local w = e.width*8 + 5
	local h = count*AC_ROWH + 2
	return x, y, w, h
end

--the list's scroll bar: a GUI scrollbar, the same as a long dropdown's. Its value (0-1) is where the list is scrolled to
local function scrollbar()
	if not AC.bar then
		AC.bar = guielement:new("scrollbar", 0, 0, 40, 6, 10, 0, "ver")
		AC.bar.active = false
	end
	return AC.bar
end

--puts the scroll bar along the list's right edge, with a handle as tall as the part of the list that shows
local function placebar()
	local bar = scrollbar()
	local count = rowcount()
	local x, y, w, h = acbox(count)
	local track = h - 4
	local handle = track
	if #AC.items > 0 then
		handle = math.max(8, math.min(track, track*count/#AC.items))
	end
	bar.x, bar.y = x + w - AC_BARW, y + 2
	bar.height = handle
	bar.yrange = track - handle
end

--the list's scroll, in game pixels: what the scroll bar says
local function getscroll()
	local range = scrollrange()
	if range <= 0 then
		return 0
	end
	return scrollbar().value*range
end

local function setscroll(px)
	local range = scrollrange()
	if range <= 0 then
		scrollbar().value = 0
	else
		scrollbar().value = math.max(0, math.min(1, px/range))
	end
	AC.scroll = getscroll()
end

local function resetscroll()
	AC.wheelanim = nil
	setscroll(0)
end

--keeps the selected suggestion in view: the keyboard jumps straight there, like in a dropdown
local function scrolltosel()
	local view = rowcount()*AC_ROWH
	local top = (AC.sel-1)*AC_ROWH
	local bottom = top + AC_ROWH
	local scroll = getscroll()
	if top < scroll then
		scroll = top
	elseif bottom > scroll + view then
		scroll = bottom - view
	end
	AC.wheelanim = nil
	setscroll(scroll)
end

--the suggestion (its place in AC.items) under the mouse, not counting the scroll bar
acrowat = function(mx, my)
	if not AC.open then
		return nil
	end
	local count = rowcount()
	local x, y, w, h = acbox(count)
	local barw = 0
	if hasbar() then
		barw = AC_BARW
	end
	local gx, gy = mx/scale, my/scale
	if gx < x or gx >= x+w-barw or gy < y+1 or gy >= y+h-1 then
		return nil
	end
	local i = math.floor((gy-y-1+getscroll())/AC_ROWH)+1
	return math.max(1, math.min(#AC.items, i))
end

--whether a click is on the scroll bar's column
local function acbarat(mx, my)
	if not AC.open or not hasbar() then
		return false
	end
	local x, y, w, h = acbox(rowcount())
	local gx, gy = mx/scale, my/scale
	return gx >= x+w-AC_BARW and gx < x+w and gy >= y and gy < y+h
end

--the mouse wheel over the list scrolls it the way a dropdown's long list scrolls (see guielement:wheelscroll in
--gui.lua): every notch moves it DROPDOWN_WHEEL_PIXELS screen pixels (less with a fine wheel or a touchpad), sliding
--there on the same curve, and a notch that comes in mid-slide carries on at the speed the list already has.
--True when the mouse was over the list
acwheel = function(mx, my, dir)
	if not AC.open then
		return false
	end
	local count = rowcount()
	local x, y, w, h = acbox(count)
	local gx, gy = mx/scale, my/scale
	if gx < x or gx >= x+w or gy < y or gy >= y+h then
		return false
	end
	local range = scrollrange()
	if range <= 0 or scrollbar().dragging then
		return true
	end
	local pixels = dir*(mousewheelamount or 1)*DROPDOWN_WHEEL_PIXELS/scale --screen pixels to game pixels
	local now = love.timer.getTime()
	local anim = AC.wheelanim
	local current = getscroll()
	local velocity = 0 --game pixels per second
	if anim then
		local a = gui_wheelanimposition(anim, now - 0.001)
		local b = gui_wheelanimposition(anim, now)
		current = b
		velocity = (b-a)/0.001
	end
	local target = math.max(0, math.min(range, ((anim and anim.to) or current) + pixels))
	local delta = target - current
	if math.abs(delta) < 0.01 then
		return true --already at the end
	end
	local duration = gui_wheelduration(delta)
	--the curve's first control point is tilted so the slide starts at the speed it already had
	local slope = velocity*duration/delta
	slope = math.max(-1000, math.min(1000, slope))
	AC.wheelanim = {from = current, to = target, start = now, duration = duration, y1 = 0.42*slope}
	AC.keyed = false --the suggestion under the mouse takes over again
	return true
end

--a click on the scroll bar's column: on the handle it grabs it, anywhere else on the track it jumps the handle under
--the mouse and grabs it. True when the click was on the column
acbarclick = function(mx, my)
	if not acbarat(mx, my) then
		return false
	end
	local bar = scrollbar()
	AC.wheelanim = nil --dragging takes over from a wheel slide
	if not bar:inhighlight(mx, my) and bar.yrange > 0 then
		bar.value = math.max(0, math.min(1, (my/scale - bar.y - bar.height/2)/bar.yrange))
	end
	bar:click(mx, my, "l")
	AC.scroll = getscroll()
	return true
end

function customhud_autocompleteaccept(i)
	local item = AC.items[i or AC.sel]
	if not item then
		return false
	end
	setinput("customhudvalue", applysuggestion(item))
	AC.sel = 1
	resetscroll()
	AC.keyed = false
	AC.key = false --(work the list out again for the new text)
	return true
end

acupdate = function(dt)
	local e = valueinput()
	local el = selectedelement()
	local wanted = false
	if el and e and e.active and e.inputting and editor_gui_interaction_enabled() then
		local vt = CUSTOMHUD_TYPES[guielements["customhudtype"].var]
		local localasset = (guielements["customhudlocal"].var == true)
		local key = vt .. "|" .. tostring(localasset) .. "|" .. e.value
		if key ~= AC.key then
			AC.key = key
			AC.items = suggestions(e.value, vt, localasset)
			AC.sel = 1
			AC.keyed = false
			resetscroll()
			if AC.dismissed ~= e.value then
				AC.dismissed = false
			end
		end
		wanted = (#AC.items > 0 and AC.dismissed == false)
	else
		AC.key = false
		AC.dismissed = false
	end
	AC.open = wanted
	if wanted then
		AC.sel = math.max(1, math.min(AC.sel, #AC.items))
	end

	--the scroll bar: dragging it, or a wheel slide, moves the list
	local bar = scrollbar()
	local mx, my = love.mouse.getPosition()
	local before = AC.scroll or 0
	if AC.open then
		placebar()
	end
	bar.active = AC.open and hasbar()
	if bar.dragging and not (bar.active and love.mouse.isDown("l")) then
		bar:unclick(mx, my) --(the bar isn't one of the editor's elements, so the release is passed on from here)
	end
	bar:update(dt)
	if AC.wheelanim then
		if bar.dragging or not AC.open then
			AC.wheelanim = nil
		else
			local pos, done = gui_wheelanimposition(AC.wheelanim, love.timer.getTime())
			if done then
				AC.wheelanim = nil
			end
			setscroll(pos)
		end
	end
	AC.scroll = getscroll()
	local scrolled = math.abs(AC.scroll - before) > 0.001

	--the highlight follows the row under the mouse when the mouse moves, or when the list moves under it. With the
	--mouse off the list, a scrolled list keeps the selection on a row in full view
	local hover = acrowat(mx, my)
	local moved = AC.lastmouse and (AC.lastmouse[1] ~= mx or AC.lastmouse[2] ~= my)
	if hover and (moved or scrolled) then
		AC.sel = hover
		AC.keyed = false
	elseif scrolled and AC.open and not AC.keyed then
		local view = rowcount()*AC_ROWH
		local first = math.ceil(AC.scroll/AC_ROWH - 0.001) + 1
		local last = math.floor((AC.scroll+view)/AC_ROWH + 0.001)
		AC.sel = math.max(first, math.min(AC.sel, last))
	end
	AC.hover = hover
	AC.lastmouse = {mx, my}

	--the highlight glides between rows. It's kept in list coordinates, so it moves with the list as it scrolls
	local pill = AC.pill or {a = 0}
	AC.pill = pill
	local f = 1 - math.exp(-dt*24)
	if AC.open and AC.items[AC.sel] then
		local ty = (AC.sel-1)*AC_ROWH
		if pill.a < 0.05 or not pill.cy then
			pill.cy = ty
		else
			pill.cy = lerp(pill.cy, ty, f)
		end
		pill.a = lerp(pill.a, 1, f)
	else
		pill.a = lerp(pill.a, 0, f)
	end
end

--love.keypressed runs this before the text inputs get the key: true when the list used it
function customhud_autocompletekeypressed(key)
	if not AC.open or not tabopen() then
		return false
	end
	local n = #AC.items
	if key == "down" then
		if AC.keyed then
			AC.sel = AC.sel % n + 1
		end
		AC.keyed = true
		scrolltosel()
		return true
	elseif key == "up" then
		if AC.keyed then
			AC.sel = (AC.sel - 2) % n + 1
		else
			AC.sel = n
		end
		AC.keyed = true
		scrolltosel()
		return true
	elseif key == "tab" then
		return customhud_autocompleteaccept()
	elseif (key == "return" or key == "enter" or key == "kpenter") and AC.keyed then
		return customhud_autocompleteaccept()
	elseif key == "escape" then
		AC.dismissed = valueinput().value --(comes back once the text changes)
		AC.open = false
		return true
	end
	return false
end

local function acdraw()
	if not valueinput() then
		return
	end
	if AC.open then
		--kept for the closing animation
		AC.drawnitems = AC.items
		AC.drawnscroll = AC.scroll or 0
		AC.drawncount = rowcount()
		AC.drawnbar = hasbar()
	end
	local items = AC.drawnitems or {}
	local count = AC.drawncount or 0
	if #items == 0 or count == 0 then
		return
	end
	local scroll = AC.drawnscroll or 0
	local x, y, w, h = acbox(count)
	local barw = 0 --room kept on the right for the scroll bar
	if AC.drawnbar then
		barw = AC_BARW
	end
	local chars = math.floor((w-4-barw)/8)
	local top, bottom = y+1, y+h-1 --the part of the panel the rows show in
	local rows = {}
	--the highlight goes first, so it pops with the panel and sits under the text. It's cut to the panel
	table.insert(rows, {y = y, h = h, draw = function()
		local pill = AC.pill
		if pill and pill.a > 0.01 and pill.cy then
			local py = top + pill.cy - scroll
			local pt, pb = math.max(py, top), math.min(py+AC_ROWH-1, bottom)
			if pb - pt > 0.5 then
				guiglass.pill((x+1)*scale, pt*scale, (w-2-barw)*scale, (pb-pt)*scale, math.min(3, (pb-pt)*0.4)*scale, {255, 255, 255, 70}, 0.45, pill.a)
			end
		end
	end})
	--only the rows that show, a row cut in half at the top or bottom included
	local first = math.max(1, math.floor(scroll/AC_ROWH)+1)
	local last = math.min(#items, math.floor((scroll+count*AC_ROWH-0.001)/AC_ROWH)+1)
	for i = first, last do
		local item = items[i]
		local ry = top + (i-1)*AC_ROWH - scroll
		table.insert(rows, {y = ry, h = AC_ROWH, draw = function()
			local cut = (ry < top or ry+AC_ROWH > bottom)
			if cut then
				guiglass.beginround(x*scale, top*scale, (w-barw)*scale, (bottom-top)*scale, 0)
			end
			local name = item.text
			if utf8.len(name) > chars then
				name = utf8.sub(name, 1, chars-1) .. "."
			end
			love.graphics.setColor(255, 255, 255)
			properprintF(name, (x+2)*scale, (ry+1)*scale)
			--the value it holds right now, in grey on the right, when there's room
			if item.done then
				local pv = preview(customhud_lookup(itempath(item)))
				local room = chars - utf8.len(name) - 1
				if pv ~= "" and room >= 2 then
					if utf8.len(pv) > room then
						pv = utf8.sub(pv, 1, room-1) .. "."
					end
					love.graphics.setColor(127, 127, 127)
					properprintF(pv, (x+w-2-barw-utf8.len(pv)*8)*scale, (ry+1)*scale)
				end
			end
			if cut then
				guiglass.endround()
			end
		end})
	end
	--the scroll bar along the right edge when there are more suggestions than rows, the same as a long dropdown's
	if AC.drawnbar and AC.bar then
		table.insert(rows, {y = y, h = h, draw = function()
			AC.bar:draw()
		end})
	end
	if not guielement.drawdroppanel(AC, AC.open, x, y, w, h, rows) then
		AC.drawnitems = nil --fully closed
	end
	love.graphics.setColor(255, 255, 255)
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
		label("type", 10, 104)
		label("prefix", 10, 117)
		label("suffix", 10, 131)
		label("pos", 10, 145)
		label("digits", 10, 159)
		properprintF("-", (cx+31)*scale, 159*scale)
		label("fallback", 10, 173)
		label("round", 10, 188)
		properprintF("*", (cx+58)*scale, 188*scale)
		--the offset is greyed out where it does nothing (string, text and image). Its amount only shows for the
		--ways that use one
		local offsetavailable = customhud_offsetavailable()
		if not offsetavailable then
			love.graphics.setColor(127, 127, 127)
		end
		label("offset", 10, 89)
		love.graphics.push() --(graphicsalphamult goes back at the pop, see accessibility.lua)
		if not offsetavailable then
			graphicsalphamult = graphicsalphamult*0.5
		end
		if customhud_offsetamountused() then
			guielements["customhudoffset"]:draw()
		end
		guielements["customhudoffsetmethod"]:draw()
		love.graphics.pop()
		love.graphics.setColor(255, 255, 255)

		guielements["customhudvalue"]:draw()
		guielements["customhudprefix"]:draw()
		guielements["customhudsuffix"]:draw()
		guielements["customhudx"]:draw()
		guielements["customhudy"]:draw()
		guielements["customhudmindigits"]:draw()
		guielements["customhudmaxdigits"]:draw()
		guielements["customhuddefault"]:draw()
		guielements["customhudstep"]:draw()
		guielements["customhudlocal"]:draw()
		--dropdowns last, so a closed one never sits under an input
		guielements["customhudround"]:draw()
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
	--the value field's suggestions go over the other fields
	acdraw()

	if ED.dirty then
		love.graphics.setColor(255, 127, 127)
		properprintF("*", (guielements["customhudsave"].x+guielements["customhudsave"].width+12)*scale, 205*scale)
	end
	love.graphics.setColor(255, 255, 255)
end