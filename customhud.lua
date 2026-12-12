--Custom mappack HUD (Legendary Edition v1.6.0)
--
--A mappack can replace or add to the HUD with "hudlayout.json", next to its maps and settings.txt. Pictures come from
--the mappack's "hud" folder (or the game's own graphics), and "hud/quads.json" can split a picture into animation frames.
--The Course Maker edits all of it in Custom > Text > custom hud. See the README (v1.6.0) for the full format.
--
--hudlayout.json can be:
--  {"replacedefault": true, "hideextras": false, "groups": {name: {group}, ...}, "elements": [ {element}, ... ]}
--  replacedefault (true by default) leaves out ALL of the default HUD: name, score, coins, world, time, the multiplayer
--  HUD, and the collectables, keys, health and neurotoxin timer. hideextras only does something with it off: it leaves
--  out the collectables, keys, health and neurotoxin timer while the rest of the default HUD is drawn under the custom one
--  [ {element}, ... ]   (a list of elements: replacedefault is true)
--  {element}            (a single element: replacedefault is true)
--
--An element:
--  name                  what the Course Maker's element picker calls it ("1 coins"). Only a label: it changes nothing
--                        about what's drawn. Without one, the picker says "1 element"
--  value               a text shown as it's written, an image name, or a variable: a whole "<var=key>" tag, like
--                        "<var=mariocoincount>" or "<var=mariolives[1]>" (the 1st of mariolives), a whole
--                        "<animnumber=name>" tag (the mappack's animation number called name), or a key written as a
--                        list, ["mariolives", 1]. Only those are variables: any other value is a text of its own, so
--                        "chocolate" shows chocolate and "marioscore" shows marioscore. Both tags can go anywhere in a
--                        text (and a concat's text) too, and are filled in there
--  valueoffset           numbers only: changes the value before it's rounded and shown. 2.5 adds 2.5. ["multiply", 2],
--                        ["subtract", 1], ["divide", 4], ["mod", 10], ["pow", 2], ["min", 99] and ["max", 0] use the
--                        amount, and "reverse" (times -1), "abs" and "sqrt" need none. A list of offsets is done one
--                        after another: [["multiply", 2], ["add", 1], "abs"] (a list with a list in it). Never used on default.
--                        With the string type, or tostring, offsets concat instead: ["concat", key, "start", "end" or "both"]
--                        puts the text before, after or around the value. The text is {"text": "..."}, shown as it's
--                        written, with <var=key> and <animnumber=name> tags in it put in:
--                        ["concat", {"text": "'s lives: <var=mariolives[1]>"}, "end"]
--                        An image's offsets always concat: start's text is drawn on the left of the picture and end's
--                        on its right, centred up and down on it, so ["concat", {"text": "*<var=mariocoincount>"}, "end"]
--                        draws the picture, then *12
--  tostring              true: the value is turned into its text (numbers with their digits and rounding), and the
--                        offsets only concat. The string type always works this way
--  valuetype             "number", "string", "table" or "image". Left out (auto): worked out from what's entered,
--                        see customhud_detecttype. Something that doesn't exist, or fits no type, stays unrecognised
--                        (older files' "int", "integer" and "float" are turned into "number" when they load,
--                        "array" and "dictionary" into "table", and "text" into "string")
--                        A string that isn't a variable is a text of its own: its <var=key> and <animnumber=name>
--                        tags are filled in (their numbers with the element's digits and rounding), and its offsets
--                        concat around it, the same as any other string
--                        (older files' prefix, suffix, additionalchars and additionalcharsatend are dropped when they
--                        load: concats do the same job)
--  localasset            true: images come from <mappack>/hud. Otherwise from the game's graphics
--  position              [x, y] in game pixels. Negative x or y count from the right or bottom of the screen
--  mindigits             numbers with fewer digits are filled with 0s at the start
--  maxdigits             numbers with more digits lose the extra digits on the left
--  default               used when the value doesn't exist (nil or false)
--  round                 false, true, "floor", "ceil", 5 (to the nearest 1/5) or [5, "floor"]
--  align                 "left" (default), "center" or "right". Images without an anchor: which side sits on x
--  anchor                "topleft", "center", "bottomright" and so on: which part of the element sits on its position.
--                        It goes by the element as it's shown, after its offsets (number offsets and concats),
--                        mindigits, maxdigits and round, so "5" with 3 mindigits is anchored as "005".
--                        Images: overrides the quadanchor from quads.json, and goes by the picture and its concat texts
--                        together (a quadanchor without an anchor does too). Without
--                        an anchor, a text's top sits on its y and align places it sideways. With one, align lines up
--                        each line inside the text (and goes by the anchor's side when it isn't set)
--  color                 the element's colour: [r, g, b] or [r, g, b, a] (0-255, a left out part is 255), or a
--                        variable holding a list of 3 or 4 numbers ("<var=mariocolors[1][1]>", or a key written as a
--                        list). Text defaults to the mappack's HUD colour, images to white (drawn as they are)
--  imagecolor            images only: the picture's own colour, the same way (the element's color without one)
--                        A concat's text can have a colour of its own, {"text": "...", "color": [...]}, and so can a
--                        tag, in its tags settings ({"<var=mariolives[1]>": {"color": [...]}}). A tag's colour goes
--                        over the text it's in, and a concat's over the element's
--  size                  text size or image scale (1 by default)
--  outline               true or false: overrides the HUD outline for this text
--  showif                a variable key: the element is only drawn while it's truthy, and not 0 or ""
--  if                    rows the element has to pass to be drawn (as well as its showif), with "and" or "or" between
--                        them: [["<var=mariocoincount>", "greater", 10], "and", ["<var=mariolives[1]>", "exists"]].
--                        A row is [value, operator, compare]. Both sides are written like an element's value: a whole
--                        <var=key> or <animnumber=name> tag (or a key written as a list) is a variable, anything else is
--                        a text (or number) of its own. The operators are equal, notequal, greater, less,
--                        greaterequal, lessequal, exists and notexists (the last two have no compare). "=", "==", "!=",
--                        "~=", ">", "<", ">=" and "<=" work too. and goes before or, the same as in Lua:
--                        a and b or c is (a and b) or c. "(" and ")" group rows and override that, so
--                        ["(", a, "or", b, ")", "and", c] is (a or b) and c. A row on its own can be the whole of if.
--                        See customhud_conditionsmet
--  separator             tables only: what goes between the items (a new line by default, so each item is on its own line)
--  keyseparator          tables only: what goes between a key and its value (":" by default)
--  group                 the name of the group the element is in (see "A group" below)
--  tags                  settings of their own for the <var=...> and <animnumber=...> tags in a text (the text type, or
--                        a concat's text), by tag: {"<var=mariocoincount>": {"mindigits": 2}}. Each one can have
--                        valueoffset (number offsets), mindigits, maxdigits, default and round, which work the same as
--                        the element's, on that tag's value, and color (a tag with only a color keeps the element's
--                        digits and rounding). An older tag's prefix and suffix are written into the text
--                        around the tag when it loads
--
--A group (in "groups", by name) draws a shape behind its elements, around every one of them that shows:
--  shape                 "none" (the default), "rectangle", "rounded" or "glass" (liquid glass, like the menus)
--  radius                the rounded shape's corner radius, in game pixels (4 by default, CUSTOMHUD_GROUPRADIUS). Kept
--                        between 0 and half the shape's width or height
--  anchor                "left" (the default), "center" or "right": which side of the group stays on its elements'
--                        red frames when a long heading makes it wider than them. Left grows to the right, right grows
--                        to the left, and center grows both ways. The group never moves its elements: they're where
--                        their own positions and anchors put them
--  heading               a line of text at the top of the shape, above the elements (tags work in it). A heading wider
--                        than the elements makes the group wider to fit it (see anchor)
--  headinganchor         "left" (the default), "center" or "right": where the heading sits along the top of the group
--  padding               [w, h]: game pixels of room between the elements and the shape's sides, and top and bottom
--  color                 [r, g, b] or [r, g, b, a] (0-255): the shape's fill (black, half see-through, by default),
--                        or the glass's tint
--  animated              true (the default) or false: whether the shape eases and fades when its elements change
--When one of a group's elements starts or stops showing, its shape eases to its new size (ease_out_quad, over
--CUSTOMHUD_GROUPEASETIME), unless the group has "animated": false. Then it goes straight to its new size, and shows
--or goes away at once. See drawgroups

customhud = {
	elements = {},
	replacedefault = true,
	hideextras = false,
	extra = {}, --top-level keys of hudlayout.json this file doesn't know about, written back as they were
	groups = {}, --the groups' settings, by name
	images = {}, --loaded pictures by "local:" or "game:" plus the name, false when not found
	quads = {}, --quads.json by image name
	quadcache = {}, --built frames by image key
	timer = 0,
	loadedfor = false,
	errors = {}, --when each error notice last happened, so one that keeps happening is only shown once while it lasts
}

CUSTOMHUD_MAXLINES = 22 --the most lines an element shows: as many as fit on the screen (224 pixels, 10 a line)
CUSTOMHUD_FILE = "hudlayout.json"
CUSTOMHUD_FOLDER = "hud"
CUSTOMHUD_QUADTIME = 0.1 --how long a frame lasts when quads.json has frames but no quadtime

CUSTOMHUD_TYPES = {"auto", "number", "string", "table", "image"}
CUSTOMHUD_ALIGNS = {"left", "center", "right"}
CUSTOMHUD_ROUNDS = {"none", "round", "floor", "ceil"}
CUSTOMHUD_SHAPES = {"none", "rectangle", "rounded", "glass"} --a group's shape
CUSTOMHUD_GROUPFIELDS = {"heading", "headinganchor", "shape", "radius", "anchor", "padding", "color", "animated"} --what a group can have
CUSTOMHUD_GROUPANCHORS = {"left", "center", "right"} --a group's anchor
CUSTOMHUD_HEADINGANCHORS = {"left", "center", "right"} --where a group's heading sits

--the order fields are written in, so the file stays easy to read
local FIELDORDER = {"name", "value","tostring", "valueoffset", "valuetype", "localasset", "position", "group",
	"mindigits", "maxdigits", "default", "round", "align", "anchor", "color", "imagecolor", "size", "outline", "showif", "if", "separator", "keyseparator", "tags"}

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
--older types that are just "table" now: lists and other tables are shown the same way
local OLDTABLETYPES = {array = true, dictionary = true, dict = true}

--an element's if rows (see customhud_conditionsmet): the operators, in the order the Course Maker shows them, and what
--the Course Maker's operator dropdown shows for the ones that are symbols (exists and notexists show their words)
CUSTOMHUD_CONDITIONOPS = {"equal", "notequal", "greater", "less", "greaterequal", "lessequal", "exists", "notexists"}
CUSTOMHUD_CONDITIONSYMBOLS = {equal = "=", notequal = "!=", greater = ">", less = "<", greaterequal = ">=", lessequal = "<="}
CUSTOMHUD_CONDITIONJOINS = {"and", "or"}

CUSTOMHUD_CONCATATS = {"start", "end", "both"} --where a concat puts its text
CUSTOMHUD_OFFSETS = {"none", "add", "subtract", "multiply", "divide", "reverse", "abs", "sqrt", "mod", "pow", "min", "max"}
local UNARYOFFSETS = {reverse = true, abs = true, sqrt = true} --(these don't use an amount)

------------------------------------------------------------
-- errors
------------------------------------------------------------

--splits a text into lines of at most maxchars characters, at spaces. A word longer than a line is cut up
local function wraptext(text, maxchars)
	local lines, line = {}, ""
	for found in tostring(text):gmatch("%S+") do
		local word = found
		while utf8.len(word) > maxchars do
			if line ~= "" then
				table.insert(lines, line)
				line = ""
			end
			local cut = utf8.offset(word, maxchars+1)
			table.insert(lines, word:sub(1, cut-1))
			word = word:sub(cut)
		end
		if line == "" then
			line = word
		elseif utf8.len(line) + 1 + utf8.len(word) <= maxchars then
			line = line .. " " .. word
		else
			table.insert(lines, line)
			line = word
		end
	end
	if line ~= "" then
		table.insert(lines, line)
	end
	return table.concat(lines, "\n")
end

--shows text as a red notice, wrapped to fit the screen. A notice that keeps happening (every frame, say) is shown once,
--then waits: it only shows again once it has stopped happening for CUSTOMHUD_ERRORGAP seconds and comes back. A
--different one shows straight away. Loading the custom HUD again lets every notice show again
function customhud_notice(text)
	local msg = tostring(text)
	local now = love.timer.getTime()
	local last = customhud.errors[msg]
	customhud.errors[msg] = now
	--(a long frame, like a map load, doesn't count as the error being gone)
	if last and now - last <= CUSTOMHUD_ERRORGAP + love.timer.getDelta() then
		return false
	end
	local maxchars = math.max(10, math.min(CUSTOMHUD_ERRORWIDTH, math.floor(((width or 25)*16-10)/8)))
	print(msg)
	local ok, wrapped = pcall(wraptext, msg, maxchars) --(text that isn't valid UTF-8 can't be wrapped: it's shown as it is)
	if ok then
		msg = wrapped
	end
	notice.new(msg, notice.red, 6)
	return true
end

--shows an error as a red notice instead of crashing (see customhud_notice)
function customhud_error(err)
	return customhud_notice("custom hud error: " .. tostring(err))
end

CUSTOMHUD_ERRORWIDTH = 40 --the most characters in a line of an error notice
CUSTOMHUD_ERRORGAP = 0.5 --how long an error has to stop happening before its notice can show again

--runs f(...) and shows a notice instead of crashing if it errors. With draw, everything it pushed is popped and the
--scissor is cleared, so the rest of the frame draws as usual
local function guarded(f, draw)
	return function(...)
		local depth = draw and love.graphics.getStackDepth()
		local results = {pcall(f, ...)}
		if results[1] then
			return unpack(results, 2, table.maxn(results))
		end
		if draw then
			while love.graphics.getStackDepth() > depth do
				love.graphics.pop()
			end
			love.graphics.setScissor()
			love.graphics.setColor(255, 255, 255)
		end
		customhud_error(results[2])
		return nil
	end
end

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
	customhud.groups = {}
	customhud.groupstate = {} --(every group's shape starts where it goes, without easing)
	customhud.quads = {}
	customhud.errors = {}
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
			if type(t.groups) == "table" then
				for name, g in pairs(t.groups) do
					if type(g) == "table" then
						customhud.groups[tostring(name)] = g
					end
				end
			end
			for k, v in pairs(t) do
				if k ~= "elements" and k ~= "replacedefault" and k ~= "hideextras" and k ~= "groups" then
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

--whether the collectables, keys, health and neurotoxin lines are left out. A custom HUD that takes the default HUD's
--place (replacedefault, the default) takes all of it, extras included. hideextras only matters with replacedefault off
function customhud_hidesextras()
	return customhud_active() and (customhud.replacedefault or customhud.hideextras)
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
		local divisible = true
		if type(data.quadsize) == "table" then
			qw = tonumber(data.quadsize[1]) or iw
			qh = tonumber(data.quadsize[2]) or ih
			--like a custom enemy's quadcount: the picture has to split into whole frames, or it's drawn whole
			if qw <= 0 or qh <= 0 or qw ~= math.floor(qw) or qh ~= math.floor(qh) then
				divisible = false
				customhud_notice("quadsize for " .. name .. " has to be whole numbers above 0")
			elseif iw % qw ~= 0 then
				divisible = false
				customhud_notice("image width for " .. name .. " (" .. iw .. ") not divisible by quadsize (" .. qw .. ")")
			elseif ih % qh ~= 0 then
				divisible = false
				customhud_notice("image height for " .. name .. " (" .. ih .. ") not divisible by quadsize (" .. qh .. ")")
			end
		end
		if divisible and type(data.quads) == "table" then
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

--the name in an animation number tag, "<animnumber=name>" (the whole of s, spaces around it allowed, "animnumber" in
--any capitals), or nil when s isn't one
function customhud_animnumbername(s)
	if type(s) ~= "string" then
		return nil
	end
	local tag, name = s:match("^%s*<(%a+)=(.-)>%s*$")
	if tag and tag:lower() == "animnumber" and not name:find("[<>]") then
		return name
	end
	return nil
end

--the key inside a variable tag's text, "mariolives[1]" -> {"mariolives", 1}: var[n1][n2] is an indexed key, and
--anything else is a name (or a dotted key, the older way)
function customhud_tagkey(inner)
	local t = tostring(inner):match("^%s*(.-)%s*$")
	if t:find("%[") then
		local root, parts, open, ok = customhud_scankey(t)
		if ok and open == nil and #parts > 0 then
			local path = {tonumber(root) or root}
			for _, p in ipairs(parts) do
				path[#path+1] = p
			end
			return path
		end
	end
	return t
end

--the key in a variable tag, "<var=key>" (the whole of s, spaces around it allowed, "var" in any capitals), or nil when
--s isn't one
function customhud_varkey(s)
	if type(s) ~= "string" then
		return nil
	end
	local tag, inner = s:match("^%s*<(%a+)=(.-)>%s*$")
	if tag and tag:lower() == "var" and not inner:find("[<>]") and inner:match("%S") then
		return customhud_tagkey(inner)
	end
	return nil
end

--the value of the animation number called name (set by animations' "setnumber" action), or nil when it isn't set
function customhud_animnumber(name)
	if type(animationnumbers) == "table" and type(animationnumbers[name]) == "number" then
		return animationnumbers[name]
	end
	return nil
end

--looks a variable key up. Functions and other objects never count (nothing in the game is called). An animation number
--tag, "<animnumber=name>", gives that animation number
function customhud_lookup(key)
	local animname = customhud_animnumbername(key)
	if animname then
		return customhud_animnumber(animname)
	end
	local varkey = customhud_varkey(key)
	if varkey ~= nil then
		return customhud_lookup(varkey)
	end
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

--whether an element's value is a variable: a whole "<var=key>" or "<animnumber=name>" tag, or a key written in the
--file as a list (["mariolives", 1]). Any other value is a text of its own and is shown as it's written, so "chocolate"
--shows chocolate and "marioscore" shows marioscore (<var=marioscore> shows the score)
function customhud_valueisvariable(value)
	if type(value) == "table" then
		return true
	end
	return type(value) == "string" and (customhud_animnumbername(value) ~= nil or customhud_varkey(value) ~= nil)
end

--an element's value: what its variable holds, or the value itself when it isn't a variable. nil without a value
function customhud_value(el)
	local value = el.value
	if customhud_valueisvariable(value) then
		return customhud_lookup(value)
	end
	if value == "" then
		return nil
	end
	return value
end

------------------------------------------------------------
-- colours
------------------------------------------------------------

--whether a colour setting is a variable's instead of its own numbers: a text (a whole "<var=key>" tag, or a dotted
--key), or a key written as a list (["mariocolors", 1, 1]: its first part is a name, where a colour's is a number)
function customhud_colourisvariable(spec)
	return type(spec) == "string" or (type(spec) == "table" and type(spec[1]) == "string")
end

local function colourbyte(n)
	return math.max(0, math.min(255, n))
end

--a colour setting as {r, g, b, a} (0-255), or nil when it isn't set:
-- * its own numbers, [r, g, b] or [r, g, b, a]: a part that's left out (or isn't a number) is 255. With no numbers
--   at all, it isn't set
-- * a variable (see customhud_colourisvariable): its value has to be a list of 3 or 4 numbers, [r, g, b] or
--   [r, g, b, a] (a left out a is 255). Anything else (a variable that isn't there, a text, 2 numbers) counts as not set
function customhud_colour(spec)
	if spec == nil or spec == false or spec == "" then
		return nil
	end
	if customhud_colourisvariable(spec) then
		local v = customhud_lookup(spec)
		if type(v) ~= "table" then
			return nil
		end
		local n = #v
		if n ~= 3 and n ~= 4 then
			return nil
		end
		for i = 1, n do
			if type(v[i]) ~= "number" or v[i] ~= v[i] then
				return nil
			end
		end
		return {colourbyte(v[1]), colourbyte(v[2]), colourbyte(v[3]), colourbyte(v[4] or 255)}
	end
	if type(spec) ~= "table" then
		return nil
	end
	local c, any = {}, false
	for i = 1, 4 do
		local n = tonumber(spec[i])
		if n and n == n then
			c[i] = colourbyte(n)
			any = true
		else
			c[i] = 255
		end
	end
	if any then
		return c
	end
	return nil
end

--Parts of an element's text can have colours of their own (a concat's text, a tag), so while an element is drawn its
--text carries marks: COLOURON, the colour's place in runcolours, COLOURMID, the coloured text, then COLOUROFF. They
--nest (a tag in a coloured concat), and COLOUROFF goes back to the colour before. Outside drawing, runcolours is nil and
--no marks are put in, so customhud_text gives plain text to everything else
local COLOURON, COLOURMID, COLOUROFF = "\1", "\2", "\3"
local runcolours = nil

--s marked to be drawn in colour c (s as it is when c is nil, s is empty or nothing is being drawn)
local function colourwrap(c, s)
	if not runcolours or not c or s == "" then
		return s
	end
	runcolours[#runcolours+1] = c
	return COLOURON .. #runcolours .. COLOURMID .. s .. COLOUROFF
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
--the digits before a decimal point (as text) with mindigits and maxdigits on them: fewer than mindigits are filled
--with 0s at the start ("5" with 2 is "05"), and more than maxdigits lose the extra ones on the left
function customhud_applydigits(intpart, mindigits, maxdigits)
	maxdigits = tonumber(maxdigits)
	if maxdigits and maxdigits >= 1 and #intpart > maxdigits then
		intpart = intpart:sub(-math.floor(maxdigits))
	end
	mindigits = tonumber(mindigits)
	if mindigits and #intpart < mindigits then
		intpart = string.rep("0", math.floor(mindigits)-#intpart) .. intpart
	end
	return intpart
end

--a text that's a plain number ("5", "-12", "3.25") with mindigits and maxdigits on its digits, worked on the text
--itself so nothing about it changes but the digits. Any other text is given back as it is
function customhud_textdigits(s, mindigits, maxdigits)
	if mindigits == nil and maxdigits == nil then
		return s
	end
	local sign, intpart, frac = s:match("^(%-?)(%d+)(%.?%d*)$")
	if not intpart or frac == "." then
		return s
	end
	return sign .. customhud_applydigits(intpart, mindigits, maxdigits) .. frac
end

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
	intpart = customhud_applydigits(intpart, mindigits, maxdigits)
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

--whether a valueoffset is a list of offsets instead of one: a list with a list in it, like [["multiply", 2], ["add", 1]].
--(["multiply", 2] and [2, "multiply"] are one offset)
--a concat offset: ["concat", key, where]. Its key can be a list itself (["mariolives", 1]), so it's never read as a list
--of offsets
local function isconcat(o)
	return type(o) == "table" and type(o[1]) == "string" and o[1]:lower() == "concat"
end

local function offsetismulti(o)
	if type(o) ~= "table" or isconcat(o) then
		return false
	end
	for _, v in ipairs(o) do
		if type(v) == "table" then
			return true
		end
	end
	return false
end

--every offset of a valueoffset, in the order they're done, as {method, amount} (amount is nil for the ones without
--one), or {"concat", key, where} for a concat. nil and "none" give none, and so does a concat without a key
function customhud_offsetlist(o)
	local list = {}
	local items = {o}
	if offsetismulti(o) then
		items = o
	end
	for _, item in ipairs(items) do
		if isconcat(item) then
			local where = tostring(item[3] or "end"):lower()
			if where ~= "start" and where ~= "both" then
				where = "end"
			end
			if item[2] ~= nil and item[2] ~= "" then
				list[#list+1] = {"concat", item[2], where}
			end
		else
			local method, amount = customhud_offsetspec(item)
			if method and method ~= "none" then
				list[#list+1] = {method, amount}
			end
		end
	end
	return list
end

--a list of {method, amount} as a valueoffset, the shortest way: nothing is nil, one offset is 2.5 (add), "abs" or
--["multiply", 2], and more than one are each a list, [["add", 2.5], ["abs"]], so they're never read as one offset
function customhud_makeoffset(list)
	if #list == 0 then
		return nil
	end
	if #list == 1 then
		local method, amount = list[1][1], list[1][2]
		if method == "concat" then
			return {"concat", amount, list[1][3]}
		elseif UNARYOFFSETS[method] or amount == nil then
			return method
		elseif method == "add" then
			return amount
		end
		return {method, amount}
	end
	local out = {}
	for i, o in ipairs(list) do
		if o[1] == "concat" then
			out[i] = {"concat", o[2], o[3]}
		elseif UNARYOFFSETS[o[1]] or o[2] == nil then
			out[i] = {o[1]}
		else
			out[i] = {o[1], o[2]}
		end
	end
	return out
end

--one offset done to a number. Mod is Lua's (the result has the amount's sign), min and max keep the value from going
--over or under the amount: ["min", 99] shows 99 at most, ["max", 0] shows 0 at least
local function applyoneoffset(n, method, amount)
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

--a number with valueoffset done to it: every offset in it, one after another (concats are left out)
function customhud_applyoffset(n, o)
	for _, offset in ipairs(customhud_offsetlist(o)) do
		if offset[1] ~= "concat" then
			n = applyoneoffset(n, offset[1], offset[2])
		end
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

--what goes between a table's items: a new line unless the element says otherwise, so each item is on its own line
local function itemseparator(el)
	if el.separator ~= nil then
		return tostring(el.separator)
	end
	return "\n"
end

--a table's keys in a fixed order: numbers first, smallest first, then names alphabetically
local function tableorder(a, b)
	local ta, tb = type(a), type(b)
	if ta ~= tb then
		return ta == "number"
	end
	if ta == "number" then
		return a < b
	end
	local la, lb = a:lower(), b:lower()
	if la ~= lb then
		return la < lb
	end
	return a < b
end

--a table as text: every key with its value, "key:value", so a list ({5, 3}) shows "1:5 2:3" the same way a table with
--names ({coins = 5}) shows "coins:5". Only numbers, text and true or false are shown: a table inside it is left out
local function formattable(el, v, offset)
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
	table.sort(keys, tableorder)
	--only as many items as there are lines to show them on (CUSTOMHUD_MAXLINES): the rest would never be seen, and a
	--huge table (a class, say) would take long to turn into text every frame
	local sep = itemseparator(el)
	local _, sepbreaks = sep:gsub("\n", "")
	local lines = 1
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
			local ks
			if type(k) == "number" then
				ks = customhud_numbertostring(k)
			else
				ks = k
			end
			local part = ks .. keysep .. s
			local _, breaks = part:gsub("\n", "")
			if #parts > 0 then
				breaks = breaks + sepbreaks
			end
			if lines + breaks > CUSTOMHUD_MAXLINES then
				break
			end
			lines = lines + breaks
			table.insert(parts, part)
		end
	end
	return table.concat(parts, sep)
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
		elseif type(v) == "number" then
			return formatnumber(el, v) --(digits and rounding, but no number offsets: the string type's offsets concat)
		elseif type(v) == "string" then
			return customhud_textdigits(v, el.mindigits, el.maxdigits)
		end
		return tostring(v)
	elseif vt == "table" then
		if type(v) ~= "table" then
			return nil
		end
		return formattable(el, v, offset)
	end
	--auto
	if type(v) == "number" then
		return formatnumber(el, v, offset)
	elseif type(v) == "table" then
		return formattable(el, v, offset)
	elseif type(v) == "string" then
		return customhud_textdigits(v, el.mindigits, el.maxdigits)
	end
	return tostring(v)
end

--older files could have a prefix and suffix (and before them, additionalchars and additionalcharsatend) on an element.
--Those are dropped as the layout loads, so the next save leaves them out: concats do the same job.
--A tag's prefix and suffix are written into the text around every use of that tag instead (the text type's value and
--every concat's text), and taken out of the tag's settings. A tag left with no settings is taken out of tags
function customhud_migratechars(el)
	el.prefix = nil
	el.suffix = nil
	el.additionalchars = nil
	el.additionalcharsatend = nil
	if type(el.tags) ~= "table" then
		return
	end
	local affixes = {}
	for canon, set in pairs(el.tags) do
		if type(set) == "table" and (set.prefix ~= nil or set.suffix ~= nil) then
			affixes[canon] = {tostring(set.prefix or ""), tostring(set.suffix or "")}
			set.prefix = nil
			set.suffix = nil
			if next(set) == nil then
				el.tags[canon] = nil
			end
		end
	end
	if next(el.tags) == nil then
		el.tags = nil
	end
	if next(affixes) == nil then
		return
	end
	local function fold(text)
		return (tostring(text):gsub("<(%a+)=([^<>]-)>", function(tag, inner)
			local a = affixes[customhud_tagcanon(tag, inner)]
			if a then
				return a[1] .. "<" .. tag .. "=" .. inner .. ">" .. a[2]
			end
			return nil
		end))
	end
	if tostring(el.valuetype):lower() == "text" and type(el.value) == "string" then
		el.value = fold(el.value)
	end
	local list = customhud_offsetlist(el.valueoffset)
	local changed = false
	for _, o in ipairs(list) do
		if o[1] == "concat" and customhud_concatisliteral(o[2]) then
			o[2] = {text = fold(o[2].text), color = o[2].color}
			changed = true
		end
	end
	if changed then
		el.valueoffset = customhud_makeoffset(list)
	end
end

--older files used "array", "dictionary" (and "dict") as types. Both are "table" now, which shows every table the same way.
--They also used "int", "integer" and "float" as types. They're all "number" now: "float" already was one, and an
--int rounded down by itself, so it becomes a number with "round": "floor" (unless it already had a round of its own)
function customhud_migratetype(el)
	if el.valuetype == nil then
		return
	end
	local vt = tostring(el.valuetype):lower()
	if OLDTABLETYPES[vt] then
		el.valuetype = "table"
		return
	end
	if vt == "text" then
		el.valuetype = "string" --(the text type was a string with its tags filled in, which every string does now)
		return
	end
	if not OLDNUMERICTYPES[vt] then
		return
	end
	if vt ~= "float" and (el.round == nil or el.round == false) then
		el.round = "floor"
	end
	el.valuetype = "number"
end

--whether a value is a text of its own with a <var=...> or <animnumber=...> tag in it: a string element shows it with
--its tags filled in. A whole tag on its own is a variable instead, so it doesn't count
function customhud_istemplate(value)
	if type(value) ~= "string" or customhud_valueisvariable(value) then
		return false
	end
	local lower = value:lower()
	return (lower:find("<var=[^<>]*>") or lower:find("<animnumber=[^<>]*>")) ~= nil
end

--the type an auto element (no valuetype) is, worked out from what's entered, or nil while it's unrecognised:
-- * a variable (a whole <var=...> or <animnumber=...> tag, or a list key) that exists: "number" for a number,
--   "string" for a text, "table" for a table with a number, a text, or true or false in it (a table of only tables
--   shows nothing, so it fits no type). One that doesn't exist, or is true or false, is unrecognised
-- * any other value is a text of its own: "image" for a name a picture has (in the mappack's hud folder with
--   localasset, or in the game's graphics), and "string" for the rest (with any tags in it filled in)
function customhud_detecttype(el)
	if not customhud_valueisvariable(el.value) then
		--a text of its own: a picture's name is an image, and anything else is a string, shown as it's written
		--(with any tags in it filled in)
		local name = el.value
		if type(name) == "number" then
			return "number"
		elseif type(name) ~= "string" or name == "" then
			return nil
		end
		local lower = name:lower()
		if customhud_istemplate(name) then
			return "string" --(its tags are filled in)
		end
		if name:match("%S") and not name:find("[<>%[%]]") and getimage(name, el.localasset == true) then
			return "image"
		end
		return "string"
	end
	local v = customhud_lookup(el.value)
	if v ~= nil then
		local tv = type(v)
		if tv == "number" then
			return "number"
		elseif tv == "string" then
			return "string"
		elseif tv == "table" then
			local n = 0
			for _, w in pairs(v) do
				local tw = type(w)
				if tw == "number" or tw == "string" or tw == "boolean" then
					return "table"
				end
				n = n + 1
				if n > 64 then
					break
				end
			end
		end
		return nil
	end
	return nil
end

--the type an element is shown as: its valuetype, or with auto, the type worked out from what's entered (nil while
--that's unrecognised)
function customhud_elementtype(el)
	if el.valuetype ~= nil then
		local vt = tostring(el.valuetype):lower()
		if vt ~= "auto" then
			return vt
		end
	end
	return customhud_detecttype(el)
end

--whether an element's offsets concat (the string or image type, detected or picked, or tostring) instead of changing
--a number. An image's concats are drawn as text beside the picture
function customhud_concats(el)
	local vt = customhud_elementtype(el)
	return vt == "string" or vt == "image" or el.tostring == true
end

--whether a concat's key is a text of its own, {text = "..."}, instead of a variable key
function customhud_concatisliteral(key)
	return type(key) == "table" and key.text ~= nil and key[1] == nil
end

--the text a concat's key holds: a text of its own as it is, with its tags put in (their numbers with the element's
--digits and rounding), a variable's number with the element's digits and rounding, a table the same way the table
--type shows it. Nothing when the variable doesn't exist (or is false)
local function concattext(el, key)
	if customhud_concatisliteral(key) then
		return customhud_template(el, tostring(key.text), true)
	end
	local v = customhud_lookup(key)
	if v == nil or v == false then
		return ""
	elseif type(v) == "number" then
		return formatnumber(el, v) or ""
	elseif type(v) == "table" then
		return formattable(el, v) or ""
	elseif type(v) == "string" then
		return customhud_textdigits(v, el.mindigits, el.maxdigits)
	end
	return tostring(v)
end

--s with every concat in valueoffset done to it, one after another: start puts the key's text before it, end after it
--and both on both sides. Number offsets are left out
function customhud_applyconcat(el, s, o)
	for _, offset in ipairs(customhud_offsetlist(o)) do
		if offset[1] == "concat" then
			local t = concattext(el, offset[2])
			--a concat's text in its own colour, when it has one (the element's otherwise)
			if customhud_concatisliteral(offset[2]) then
				t = colourwrap(customhud_colour(offset[2].color), t)
			end
			if offset[3] == "start" then
				s = t .. s
			elseif offset[3] == "both" then
				s = t .. s .. t
			else
				s = s .. t
			end
		end
	end
	return s
end

--a tag's value as text: numbers with the element's digits and rounding when digits is true (otherwise as they are),
--tables the way the table type shows them. Nothing for a value that doesn't exist (or is false)
local function tagtext(el, v, digits)
	if v == nil or v == false then
		return ""
	elseif type(v) == "number" then
		if digits then
			return formatnumber(el, v) or ""
		end
		return customhud_numbertostring(v)
	elseif type(v) == "table" then
		return formattable(el, v) or ""
	elseif type(v) == "string" and digits then
		return customhud_textdigits(v, el.mindigits, el.maxdigits)
	end
	return tostring(v)
end

--the fields a tag's settings can have, the same as the element's
CUSTOMHUD_TAGFIELDS = {"valueoffset", "mindigits", "maxdigits", "default", "round", "color"}

--whether a tag's settings change how its value is shown (anything but its colour): a tag with only a colour still
--gets the element's digits and rounding, the same as a tag without settings
local function tagformats(set)
	return set.valueoffset ~= nil or set.mindigits ~= nil or set.maxdigits ~= nil or set.default ~= nil or set.round ~= nil
end

--a tag the way it's kept in an element's tags: "<var=" or "<animnumber=" in lowercase, then what's in it without the
--spaces around it, then ">". "<Var= mariolives[1] >" -> "<var=mariolives[1]>"
function customhud_tagcanon(tag, inner)
	return "<" .. tostring(tag):lower() .. "=" .. tostring(inner):match("^%s*(.-)%s*$") .. ">"
end

--a tag's own settings in an element (nil when it has none)
function customhud_tagsettings(el, canon)
	if type(el.tags) == "table" and type(el.tags[canon]) == "table" then
		return el.tags[canon]
	end
	return nil
end

--a tag's value as text with its own settings: its number offsets, digits and rounding. A value that doesn't exist (an
--animation number that isn't set, a variable that isn't there) shows the tag's default instead. Without a default, an
--animation number shows 0 and a variable shows nothing
local function settingstext(el, set, v, isanim)
	local fel = {mindigits = set.mindigits, maxdigits = set.maxdigits, round = set.round, separator = el.separator, keyseparator = el.keyseparator}
	local s
	if v ~= nil and v ~= false then
		if type(v) == "number" then
			s = formatnumber(fel, v, set.valueoffset)
		elseif type(v) == "table" then
			s = formattable(fel, v, set.valueoffset)
		else
			s = customhud_textdigits(tostring(v), fel.mindigits, fel.maxdigits)
		end
	end
	if s == nil then
		if set.default ~= nil then
			if type(set.default) == "number" then
				s = formatnumber(fel, set.default)
			else
				s = tostring(set.default)
			end
		elseif isanim then
			s = formatnumber(fel, 0)
		end
	end
	if s == nil then
		return ""
	end
	return s
end

--every tag in an element's texts (a text type's value, and its concats' texts), in the order they're written, without
--doubles, then any tag that has settings but isn't written anywhere now (so its settings can still be seen and cleared)
function customhud_tagsin(el)
	local list, seen = {}, {}
	local function scan(text)
		for tag, inner in tostring(text):gmatch("<(%a+)=([^<>]-)>") do
			local t = tag:lower()
			if (t == "var" or t == "animnumber") and inner:match("%S") then
				local canon = customhud_tagcanon(tag, inner)
				if not seen[canon] then
					seen[canon] = true
					list[#list+1] = canon
				end
			end
		end
	end
	if customhud_elementtype(el) == "string" and customhud_istemplate(el.value) then --(a text of its own with tags in it)
		scan(el.value)
	end
	for _, o in ipairs(customhud_offsetlist(el.valueoffset)) do
		if o[1] == "concat" and customhud_concatisliteral(o[2]) then
			scan(o[2].text)
		end
	end
	if type(el.tags) == "table" then
		local rest = {}
		for canon in pairs(el.tags) do
			if type(canon) == "string" and not seen[canon] then
				rest[#rest+1] = canon
			end
		end
		table.sort(rest)
		for _, canon in ipairs(rest) do
			list[#list+1] = canon
		end
	end
	return list
end

--a text of its own (a string's value that isn't a variable, or a concat's text) as it's shown: everything in it as it's written, with every
--"<var=key>" replaced by that variable's value and every "<animnumber=name>" by that animation number (0 while it
--isn't set). With digits, their numbers get the element's digits and rounding. Any other <...=...> is left as it is
function customhud_template(el, s, digits)
	return (s:gsub("<(%a+)=([^<>]-)>", function(tag, inner)
		local t = tag:lower()
		if t ~= "animnumber" and t ~= "var" then
			return nil --(left as it is)
		end
		local v
		if t == "animnumber" then
			v = customhud_animnumber(inner)
		else
			v = customhud_lookup(customhud_tagkey(inner))
		end
		local set = customhud_tagsettings(el, customhud_tagcanon(tag, inner))
		local s
		if not set or not tagformats(set) then
			if t == "animnumber" and v == nil then
				v = 0
			end
			s = tagtext(el, v, digits)
		else
			s = settingstext(el, set, v, t == "animnumber")
		end
		--the tag's own colour, over whatever colour the text around it has
		if set then
			s = colourwrap(customhud_colour(set.color), s)
		end
		return s
	end))
end

--a string's own text, with its tags put in (their numbers with the element's digits and rounding)
function customhud_animtext(el, s)
	return customhud_template(el, s, true)
end

--the text an element shows, or nil when there's nothing to show
function customhud_text(el)
	local vt = customhud_elementtype(el)
	local s
	if vt == "string" and customhud_istemplate(el.value) then
		--a text of its own with tags in it: the tags filled in, then the concats around it
		s = customhud_animtext(el, el.value)
		s = customhud_applyconcat(el, s, el.valueoffset)
	elseif vt == nil then
		--(auto, unrecognised: nothing, so the fallback shows)
	else
		local v = customhud_value(el) --(a variable's value, or the value as it's written)
		if v ~= nil and v ~= false then
			if customhud_concats(el) then
				--the value's own text (no number offsets), then the concats around it
				s = formatvalue(el, v)
				if s then
					s = customhud_applyconcat(el, s, el.valueoffset)
				end
			else
				s = formatvalue(el, v, el.valueoffset)
			end
		end
	end
	if s == nil and el.default ~= nil then
		if type(el.default) == "number" then
			s = formatvalue(el, el.default)
		else
			s = customhud_textdigits(tostring(el.default), el.mindigits, el.maxdigits) --(a fallback of "5" is a number too)
		end
		--the concats go around the fallback too, as long as it isn't empty (number offsets never change it)
		if s and s ~= "" and customhud_concats(el) then
			s = customhud_applyconcat(el, s, el.valueoffset)
		end
	end
	return s
end

------------------------------------------------------------
-- conditions: an element's if rows
------------------------------------------------------------

--other ways of writing an operator, as they're typed (lowercase, without spaces, - or _)
--helpers for the if rows, in one table: the file is at the most local variables LuaJIT allows in one chunk (200)
local COND = {}

--a text input for the custom hud tab: what's typed is kept exactly as typed
--(no old-font "," to "A" or "-" to "B", and : ; | ` are allowed, since keys and tags use them)
function COND.input(...)
	local e = guielement:new("input", ...)
	e.bypassspecialcharacters = true
	e.allowsymbols = true
	return e
end

COND.ALIASES = {
	["="] = "equal", ["=="] = "equal", eq = "equal", equals = "equal",
	["!="] = "notequal", ["~="] = "notequal", ["<>"] = "notequal", ne = "notequal", neq = "notequal", notequals = "notequal",
	[">"] = "greater", gt = "greater", greaterthan = "greater",
	["<"] = "less", lt = "less", lessthan = "less",
	[">="] = "greaterequal", ge = "greaterequal", gte = "greaterequal", greaterorequal = "greaterequal",
	["<="] = "lessequal", le = "lessequal", lte = "lessequal", lessorequal = "lessequal",
	exist = "exists", notexist = "notexists", doesntexist = "notexists",
}

--an operator's name (one of CUSTOMHUD_CONDITIONOPS), or nil when s isn't one. Capitals, spaces, - and _ don't matter,
--so "not equal", "Greater_Equal" and ">=" all work
function customhud_conditionop(s)
	if type(s) ~= "string" then
		return nil
	end
	local k = s:lower():gsub("[%s_%-]", "")
	for _, op in ipairs(CUSTOMHUD_CONDITIONOPS) do
		if k == op then
			return op
		end
	end
	return COND.ALIASES[k]
end

--whether an operator has no compare (exists and notexists)
function customhud_conditionunary(op)
	return op == "exists" or op == "notexists"
end

--"and" or "or" for a join between rows (&& and || work too), or nil
function COND.conditionjoin(s)
	if type(s) ~= "string" then
		return nil
	end
	local k = s:lower():match("^%s*(.-)%s*$")
	if k == "and" or k == "&&" then
		return "and"
	elseif k == "or" or k == "||" then
		return "or"
	end
	return nil
end

--whether a part of an if list is a row: [value, operator, compare] (its 2nd part is an operator), or
--{"value": ..., "operator": ..., "compare": ...}
function COND.isconditionrow(t)
	if type(t) ~= "table" then
		return false
	end
	if t.operator ~= nil or t.op ~= nil then
		return true
	end
	return customhud_conditionop(t[2]) ~= nil
end

--an empty value (nothing, or a text with only spaces) doesn't make a row
function COND.emptycondition(v)
	return v == nil or (type(v) == "string" and not v:match("%S")) or (type(v) == "table" and #v == 0)
end

--an element's if as a list of rows, {value = ..., op = ..., compare = ..., join = "and" or "or"} (join is nil for the
--first row). A row with no value, or an operator that isn't one, is left out, and so is anything that isn't a row or a
--join. Two rows with nothing between them are joined with and
function customhud_conditionrows(spec)
	local rows = {}
	if spec == nil or spec == "" or type(spec) ~= "table" then
		return rows
	end
	local list = spec
	if COND.isconditionrow(spec) then
		list = {spec} --(a row on its own)
	end
	local join = nil
	local pending_open = 0
	for _, part in ipairs(list) do
		if part == "(" then
			pending_open = pending_open + 1
		elseif part == ")" then
			if #rows > 0 then
				rows[#rows].close = (rows[#rows].close or 0) + 1
			end
		else
			local j = COND.conditionjoin(part)
			if j then
				join = j
			elseif COND.isconditionrow(part) then
				local row
				if part.operator ~= nil or part.op ~= nil then
					row = {value = part.value, op = customhud_conditionop(part.operator or part.op), compare = part.compare}
				else
					row = {value = part[1], op = customhud_conditionop(part[2]), compare = part[3]}
				end
				if row.op and not COND.emptycondition(row.value) then
					if #rows > 0 then
						row.join = join or "and"
					end
					row.open = pending_open
					row.close = 0
					pending_open = 0
					rows[#rows+1] = row
				end
				join = nil
			end
		end
	end
	return rows
end

--one side of a row: a variable's value (a whole <var=key> or <animnumber=name> tag, or a list key), or the text or
--number as it's written. nil when it's empty or the variable isn't there
function COND.conditionside(v)
	if type(v) == "table" or customhud_valueisvariable(v) then
		return customhud_lookup(v)
	end
	if v == nil or v == "" then
		return nil
	end
	return v
end

--a side as a number: a number, or a text that's a plain number ("12", " 3.5 "). nil for anything else
function COND.conditionnumber(v)
	if type(v) == "number" then
		if v ~= v then
			return nil
		end
		return v
	elseif type(v) == "string" then
		local n = tonumber((v:match("^%s*(.-)%s*$")))
		if n and n == n then
			return n
		end
	end
	return nil
end

--whether one row is true:
-- * exists: the value is there, and isn't false. notexists is the other way round
-- * Both sides numbers (or texts that are plain numbers): compared as numbers, so "10" equals 10 and 9 is less than 10
-- * Otherwise equal and notequal compare the texts exactly (true and false as "true" and "false"), and greater, less,
--   greaterequal and lessequal are false
-- * A side that isn't there, or is a table, is never equal, greater or less than anything, so only notequal is true
function customhud_testcondition(row)
	local a = COND.conditionside(row.value)
	if row.op == "exists" then
		return a ~= nil and a ~= false
	elseif row.op == "notexists" then
		return a == nil or a == false
	end
	local b = COND.conditionside(row.compare)
	if a == nil or b == nil or type(a) == "table" or type(b) == "table" then
		return row.op == "notequal"
	end
	local na, nb = COND.conditionnumber(a), COND.conditionnumber(b)
	if na and nb then
		if row.op == "equal" then
			return na == nb
		elseif row.op == "notequal" then
			return na ~= nb
		elseif row.op == "greater" then
			return na > nb
		elseif row.op == "less" then
			return na < nb
		elseif row.op == "greaterequal" then
			return na >= nb
		elseif row.op == "lessequal" then
			return na <= nb
		end
		return false
	end
	if row.op == "equal" then
		return tostring(a) == tostring(b)
	elseif row.op == "notequal" then
		return tostring(a) ~= tostring(b)
	end
	return false
end

--whether an if list passes (true without any rows). and goes before or inside a group: a and b or c and d is
--(a and b) or (c and d). Parentheses "(" and ")" group rows and override that, so (a or b) and c works
function customhud_conditionsmet(spec)
	local rows = customhud_conditionrows(spec)
	if #rows == 0 then
		return true
	end
	--rebuild a token stream with the open/close counts the rows carry, then evaluate with a small recursive parser.
	--Order for each row must be: join (if any), then its opens, then the row, then its closes.
	--Emitting opens before the join put the join inside the parentheses, which broke groups that start on a joined row
	--(e.g. (a and b) or (c and d) became (a and b) ( or c and d)).
	local tokens = {}
	for i, row in ipairs(rows) do
		if i > 1 then
			tokens[#tokens+1] = row.join or "and"
		end
		for _ = 1, row.open or 0 do
			tokens[#tokens+1] = "("
		end
		tokens[#tokens+1] = row
		for _ = 1, row.close or 0 do
			tokens[#tokens+1] = ")"
		end
	end
	local pos = 1
	local function peek()
		return tokens[pos]
	end
	local function take()
		local t = tokens[pos]
		pos = pos + 1
		return t
	end
	local parse_or, parse_and, parse_primary
	function parse_primary()
		local t = peek()
		if t == "(" then
			take()
			local v = parse_or()
			if peek() == ")" then
				take()
			end
			return v
		end
		local row = take()
		if type(row) == "table" and row.op then
			return customhud_testcondition(row)
		end
		return true
	end
	function parse_and()
		local v = parse_primary()
		while peek() == "and" do
			take()
			--evaluate left-to-right and keep a pure boolean so later ors/ands see true/false only
			v = v and parse_primary()
		end
		return v and true or false
	end
	function parse_or()
		local v = parse_and()
		while peek() == "or" do
			take()
			v = v or parse_and()
		end
		return v and true or false
	end
	return parse_or()
end

--whether an element is drawn: its showif, then its if rows
local function shown(el)
	if el.showif ~= nil and el.showif ~= "" then
		local v = customhud_lookup(el.showif)
		if v == nil or v == false or v == 0 or v == "" then
			return false
		end
	end
	return customhud_conditionsmet(el["if"])
end

------------------------------------------------------------
-- drawing
------------------------------------------------------------

--while this is on, elements work out where they'd go (their _bounds) without drawing anything: customhud_draw does
--that first, so the groups' shapes can be drawn behind them
local measuring = false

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

--the element's colour (see customhud_colour), or fallback without one
local function colour(el, fallback)
	return customhud_colour(el.color) or fallback
end

--an image's picture colour: its imagecolor, then the element's color, then white (drawn as it is)
local function picturecolour(el)
	return customhud_colour(el.imagecolor) or colour(el, {255, 255, 255, 255})
end


--whether a text element (or an image's concat text) is outlined: the element's own outline, or the HUD's
local function textoutlined(el)
	if el.outline ~= nil then
		return (el.outline == true)
	end
	return hudoutlined()
end

--one line of text with its left edge at lx. A line is {runs = {{text, colour}, ...}, len = its characters}: each run is
--drawn in its own colour (base for a run without one). Only the characters that can be on the screen are drawn: a line
--far longer than the screen is wide (or one that's off it altogether) costs nothing for the part that isn't seen.
--Outlined, every run's outline is drawn first, so a run's outline never goes over the run before it
local function drawtextline(line, lx, ly, size, base, outlined)
	local charw = 8*size
	local len = line.len
	local first = math.max(1, math.floor((-charw - lx)/charw) + 1)
	local last = math.min(len, math.ceil((width*16 - lx)/charw) + 1)
	local onscreen = ly + 10*size > 0 and ly < height*16
	if len == 0 or not onscreen or first > last then
		return
	end
	--the part of each run that shows
	local parts = {}
	local at = 0 --(characters before the run)
	for _, run in ipairs(line.runs) do
		local text = run[1]
		local rl = utf8.len(text) or #text
		local a, b = math.max(first, at+1), math.min(last, at+rl)
		if a <= b then
			local part = text
			if a > at+1 or b < at+rl then
				part = utf8.sub(text, a-at, b-at)
			end
			parts[#parts+1] = {part, lx + (a-1)*charw, run[2] or base}
		end
		at = at + rl
		if at >= last then
			break
		end
	end
	if outlined then
		for _, p in ipairs(parts) do
			love.graphics.setColor(p[3])
			properprintFbackground(p[1], p[2]*scale, ly*scale, false, nil, size)
		end
	end
	for _, p in ipairs(parts) do
		love.graphics.setColor(p[3])
		properprintF(p[1], p[2]*scale, ly*scale, size)
	end
	love.graphics.setColor(base)
end

--a text split into its lines (at most CUSTOMHUD_MAXLINES), each one {runs, len} for drawtextline, and how wide the
--widest one is. The text's colour marks (see colourwrap) are taken out and turned into the runs' colours, carried on
--from one line to the next
local function textlines(s, size)
	local lines = {}
	local stack = {false} --(false: the element's own colour)
	local runs, len = {}, 0
	local function add(text)
		if text == "" then
			return
		end
		local c = stack[#stack] or nil
		local last = runs[#runs]
		if last and last[2] == c then
			last[1] = last[1] .. text
		else
			runs[#runs+1] = {text, c}
		end
		len = len + (utf8.len(text) or #text)
	end
	local pos = 1
	local done = false
	while pos <= #s and not done do
		local a = s:find("[\1\3\n]", pos)
		if not a then
			add(s:sub(pos))
			break
		end
		add(s:sub(pos, a-1))
		local ch = s:sub(a, a)
		if ch == "\n" then
			lines[#lines+1] = {runs = runs, len = len}
			runs, len = {}, 0
			if #lines >= CUSTOMHUD_MAXLINES then
				done = true
			end
			pos = a+1
		elseif ch == COLOUROFF then
			if #stack > 1 then
				stack[#stack] = nil
			end
			pos = a+1
		else
			local n, after = s:match("^(%d+)\2()", a+1)
			if n then
				stack[#stack+1] = (runcolours and runcolours[tonumber(n)]) or stack[#stack]
				pos = after
			else
				pos = a+1
			end
		end
	end
	if not done then
		lines[#lines+1] = {runs = runs, len = len}
	end
	local w = 0
	for _, line in ipairs(lines) do
		w = math.max(w, line.len*8*size)
	end
	return lines, w
end

--the texts an image's concats put before and after it: start goes on the left of the picture and end on its right
--(both on both sides). Done one after another, the same as a string's concats, so a later start goes in front
local CONCATMARK = "\0"
local function imageconcats(el)
	local list = customhud_offsetlist(el.valueoffset)
	local any = false
	for _, o in ipairs(list) do
		if o[1] == "concat" then
			any = true
			break
		end
	end
	if not any then
		return "", ""
	end
	local s = customhud_applyconcat(el, CONCATMARK, el.valueoffset)
	local at = s:find(CONCATMARK, 1, true)
	return s:sub(1, at-1), s:sub(at+1)
end

--an image's concat text, drawn with its left edge at lx and centred up and down on the picture (top and h). Returns
--its width and height
local function drawimagetext(el, s, lx, top, h, size)
	if s == "" then
		return 0, 0
	end
	local lines, w = textlines(s, size)
	local th = (#lines-1)*10*size + 8*size
	if not measuring then
		local outlined = textoutlined(el)
		local c = colour(el, hudtextcolor) --(each concat's own colour is in its runs)
		local ty = top + (h - th)/2
		love.graphics.setColor(c)
		for i, line in ipairs(lines) do
			drawtextline(line, lx, ty + (i-1)*10*size, size, c, outlined)
		end
	end
	return w, th
end

--how far along a line of text its x is, by align (and how far along an image, see drawimageelement)
local ALIGNAT = {left = 0, center = 0.5, right = 1}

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
	elseif ALIGNAT[el.align] then
		--without an anchor, align places the image sideways: right puts its right edge on x, center its middle.
		--Up and down still go by the quadanchor
		anchor = {ALIGNAT[el.align], anchor[2]}
	end
	local frame, w, h
	if #f.frames > 0 then
		local i = 1
		if #f.frames > 1 and f.time > 0 then
			i = math.floor(customhud.timer/f.time) % #f.frames + 1
		end
		frame = f.frames[i]
		w, h = f.sizes[i][1], f.sizes[i][2]
	else
		w, h = img:getWidth(), img:getHeight()
	end
	local iw, ih = w*size, h*size
	--the concats (the image's offsets, with their digits and tags already in them): their text on either side of the
	--picture, centred up and down on it. The anchor goes by all of it together, picture and texts, so it's worked out
	--after the offsets: the whole thing is measured first, with the picture's top left at 0, 0
	local before, after = imageconcats(el)
	local bw, bh, aw, ah = 0, 0, 0, 0
	if before ~= "" then
		local lines
		lines, bw = textlines(before, size)
		bh = (#lines-1)*10*size + 8*size
	end
	if after ~= "" then
		local lines
		lines, aw = textlines(after, size)
		ah = (#lines-1)*10*size + 8*size
	end
	local rleft, rright = -bw, iw + aw
	local rtop, rbottom = 0, ih
	if before ~= "" then
		rtop, rbottom = math.min(rtop, (ih - bh)/2), math.max(rbottom, (ih + bh)/2)
	end
	if after ~= "" then
		rtop, rbottom = math.min(rtop, (ih - ah)/2), math.max(rbottom, (ih + ah)/2)
	end
	--then the whole thing is placed by its anchor, and the picture goes where that puts it. Without concats, that's
	--just the picture, the same as before
	local bwidth, bheight = rright - rleft, rbottom - rtop
	local left, top = x - bwidth*anchor[1], y - bheight*anchor[2]
	local ileft, itop = left - rleft, top - rtop
	if not measuring then
		love.graphics.setColor(picturecolour(el))
		if frame then
			love.graphics.draw(img, frame, ileft*scale, itop*scale, 0, size*scale, size*scale)
		else
			love.graphics.draw(img, ileft*scale, itop*scale, 0, size*scale, size*scale)
		end
	end
	drawimagetext(el, before, ileft - bw, itop, ih, size)
	drawimagetext(el, after, ileft + iw, itop, ih, size)
	return left, top, bwidth, bheight
end

--a text element's anchor ({ax, ay}, the same as an image's), or nil without one: then align alone places it, with its
--top on y
local function textanchor(el)
	if type(el.anchor) == "string" then
		return ANCHORS[el.anchor:lower()]
	end
	return nil
end

local function drawtextelement(el, x, y)
	local s = customhud_text(el)
	if not s or s == "" then
		return nil
	end
	local size = tonumber(el.size) or 1
	--a text with new lines in it (a table, one item a line) is drawn a line at a time, 10 pixels apart, each line lined
	--up on its own with align
	--only the first CUSTOMHUD_MAXLINES lines: the rest can't be on the screen
	--s already has its digits (mindigits, maxdigits and round), so the size here is the size of what's shown, and the
	--anchor goes by that
	local lines, w = textlines(s, size)
	local h = (#lines-1)*10*size + 8*size
	--how far along a line its x is: 0 for left, 0.5 for center, 1 for right
	local alignat = ALIGNAT[el.align]
	local left, top = x, y
	local anchor = textanchor(el)
	if anchor then
		--the whole text is placed by its anchor, and each line is lined up inside it with align (or the anchor's own
		--side, without one)
		alignat = alignat or anchor[1]
		left, top = x - w*anchor[1], y - h*anchor[2]
	else
		alignat = alignat or 0
		left = x - w*alignat
	end
	local linex = left + w*alignat --where each line's align point goes
	local outlined = textoutlined(el)
	local c = colour(el, hudtextcolor)
	local path = nil
	if customhud_valueisvariable(el.value) then
		path = keypath(customhud_varkey(el.value) or el.value) --(the key in a <var=...> tag, or a list key)
	end
	if path and (path[1] == "mariotime" or path[1] == "hudtime") then
		local timecolour = accessibility_timecolour() --low time warning (accessibility)
		if timecolour then
			c = timecolour
		end
	end
	if measuring then
		return left, top, w, h
	end
	love.graphics.setColor(c)
	for i, line in ipairs(lines) do
		local lw = line.len*8*size
		drawtextline(line, linex - lw*alignat, top + (i-1)*10*size, size, c, outlined)
	end
	return left, top, w, h
end

function customhud_drawelement(el)
	runcolours = nil
	if not shown(el) then
		el._bounds = nil
		return
	end
	--the colours of the element's parts (its concats and tags) are kept while it's drawn (see colourwrap)
	runcolours = {}
	local x, y = elementposition(el)
	local bx, by, bw, bh
	if customhud_elementtype(el) == "image" then
		bx, by, bw, bh = drawimageelement(el, x, y)
	else
		bx, by, bw, bh = drawtextelement(el, x, y)
	end
	runcolours = nil
	if bx then
		el._bounds = {bx, by, bw, bh}
	else
		el._bounds = nil
	end
end

local guardeddrawelement = guarded(function(el) customhud_drawelement(el) end, true)

--every group name there is: the groups with settings, and every group an element is in. With how many elements each
--one has
function customhud_groupnames()
	local counts, names = {}, {}
	for name in pairs(customhud.groups) do
		if counts[name] == nil then
			counts[name] = 0
			names[#names+1] = name
		end
	end
	for _, el in ipairs(customhud.elements) do
		local g = el.group
		if g ~= nil and g ~= "" then
			g = tostring(g)
			if counts[g] == nil then
				counts[g] = 0
				names[#names+1] = g
			end
			counts[g] = counts[g] + 1
		end
	end
	table.sort(names, function(a, b)
		if a:lower() ~= b:lower() then
			return a:lower() < b:lower()
		end
		return a < b
	end)
	return names, counts
end

--a group's padding as two numbers, w and h: [w, h], a single number for both, or nothing (0)
local function grouppadding(g)
	local p = g.padding
	if type(p) == "table" then
		return tonumber(p[1]) or 0, tonumber(p[2]) or tonumber(p[1]) or 0
	end
	return tonumber(p) or 0, tonumber(p) or 0
end

--a group's heading as the text it shows (tags filled in), and how wide it is in game pixels. nil without a heading
local function groupheading(g)
	if g.heading == nil or tostring(g.heading) == "" then
		return nil, 0
	end
	local heading = customhud_template({}, tostring(g.heading), false)
	if heading == nil or tostring(heading) == "" then
		return nil, 0
	end
	heading = tostring(heading)
	return heading, (utf8.len(heading) or #heading)*8
end

--a group's headinganchor: "left", "center" or "right"
local function groupheadinganchor(g)
	local a = tostring(g.headinganchor or "left"):lower()
	if a == "center" or a == "right" then
		return a
	end
	return "left"
end

--a group's anchor: "left", "center" or "right"
local function groupanchor(g)
	local a = tostring(g.anchor or "left"):lower()
	if a == "center" or a == "right" then
		return a
	end
	return "left"
end

--the bounds l, r (its elements' red frames, put together) made wide enough for a heading hw wide. The group's anchor
--is the side that stays on the elements: left grows to the right, right grows to the left, and center grows both ways.
--The elements never move: only the shape grows around them
local function fitheading(g, l, r, hw)
	local extra = hw - (r - l)
	if extra <= 0 then
		return l, r
	end
	local a = groupanchor(g)
	if a == "center" then
		return l - extra/2, r + extra/2
	elseif a == "right" then
		return l - extra, r
	end
	return l, r + extra
end

--a group's corner radius for the rounded shape, in game pixels: its radius, or CUSTOMHUD_GROUPRADIUS without one. Never
--below 0, and never more than half the shape's width or height (w and h), so it's always a rounded rectangle
function customhud_groupradius(g, w, h)
	local r = tonumber(g.radius)
	if r == nil or r ~= r then
		r = CUSTOMHUD_GROUPRADIUS
	end
	return math.max(0, math.min(r, (w or math.huge)/2, (h or math.huge)/2))
end

--the shape (and heading) of a group whose elements that show go from l, t to r, b (game pixels), as {x, y, w, h}: the
--bounds with the padding round them and the heading's line on top. The bounds are already wide enough for the heading
--(see fitheading)
function customhud_grouprect(g, l, t, r, b)
	local padw, padh = grouppadding(g)
	local headh = 0
	if groupheading(g) then
		headh = 10 --the heading line, and a gap under it
	end
	return {l - padw, t - padh - headh, (r - l) + padw*2, (b - t) + padh*2 + headh}
end

--draws a group's shape and heading in rect {x, y, w, h} (game pixels), alpha (0-1) times as opaque. The heading goes
--where it sits inside the rect, so it moves with the shape while the shape eases (see drawgroups)
local function drawgroup(name, g, rect, alpha)
	local x, y, w, h = rect[1], rect[2], rect[3], rect[4]
	if alpha <= 0 or w <= 0 or h <= 0 then
		return
	end
	local padw, padh = grouppadding(g)
	local heading, hw = groupheading(g)
	local shape = tostring(g.shape or "none"):lower()
	local c = g.color
	if shape == "rectangle" or shape == "rounded" then
		local fill = {0, 0, 0, 128}
		if type(c) == "table" and tonumber(c[1]) then
			fill = {tonumber(c[1]) or 0, tonumber(c[2]) or 0, tonumber(c[3]) or 0, tonumber(c[4]) or 128}
		end
		love.graphics.setColor(fill[1], fill[2], fill[3], fill[4]*alpha)
		local radius = 0
		if shape == "rounded" then
			radius = customhud_groupradius(g, w, h)
		end
		love.graphics.rectangle("fill", x*scale, y*scale, w*scale, h*scale, radius*scale, radius*scale)
	elseif shape == "glass" then
		local options = {alpha = alpha}
		if type(c) == "table" and tonumber(c[1]) then
			options.tint = {tonumber(c[1]) or 0, tonumber(c[2]) or 0, tonumber(c[3]) or 0}
		end
		guiglass.panel(x*scale, y*scale, w*scale, h*scale, math.min(4, w/2, h/2)*scale, options)
	end
	if heading then
		local hx = x + padw
		local a = groupheadinganchor(g)
		if a == "center" then
			hx = x + w/2 - hw/2
		elseif a == "right" then
			hx = x + w - padw - hw
		end
		local hy = y + padh
		local tc = hudtextcolor or {255, 255, 255}
		local colour = {tc[1], tc[2], tc[3], (tc[4] or 255)*alpha}
		love.graphics.setColor(colour)
		if hudoutlined() then
			properprintFbackground(heading, hx*scale, hy*scale, true, colour, 1)
		else
			properprintF(heading, hx*scale, hy*scale, 1)
		end
	end
end

--how long a group's shape takes to ease to its new size when one of its elements starts or stops showing, in seconds
CUSTOMHUD_GROUPEASETIME = 0.25
--the rounded shape's corner radius when a group doesn't set one, in game pixels
CUSTOMHUD_GROUPRADIUS = 4

--whether a group's shape eases and fades when its elements start or stop showing: true unless it has "animated": false.
--(a global, not a local: this file is close to the 200 locals LuaJIT allows in one chunk)
function customhud_groupanimated(g)
	return not (type(g) == "table" and g.animated == false)
end

--each group's shape as it was last drawn, by name: which of its elements were showing (key), its rect {x, y, w, h}
--and alpha (0-1), and the ease going on (anim) when those elements changed
customhud.groupstate = {}

--every group's shape, behind its elements: the elements have been measured (see measuring), so their _bounds say
--where they go. When one of a group's elements starts or stops showing, its shape eases (ease_out_quad, over
--CUSTOMHUD_GROUPEASETIME) from where it was drawn to where it goes now. A group whose last element stops showing
--shrinks into its middle and fades away, and one whose first element starts showing grows out of its middle and fades
--in. With Reduce motion, the shape goes straight to its new size, and only the fading is kept. A group with
--"animated": false does neither: its shape is always where it goes, and shows or goes away at once
local function drawgroups()
	local bounds, keys = {}, {}
	for i, el in ipairs(customhud.elements) do
		local g = el.group
		if g ~= nil and g ~= "" and el._bounds then
			g = tostring(g)
			local bb = el._bounds
			local cur = bounds[g]
			if not cur then
				bounds[g] = {bb[1], bb[2], bb[1]+bb[3], bb[2]+bb[4]}
				keys[g] = tostring(i)
			else
				cur[1], cur[2] = math.min(cur[1], bb[1]), math.min(cur[2], bb[2])
				cur[3], cur[4] = math.max(cur[3], bb[1]+bb[3]), math.max(cur[4], bb[2]+bb[4])
				keys[g] = keys[g] .. "," .. i
			end
		end
	end
	local now = love.timer.getTime()
	local reduce = accessibility_reducemotion and accessibility_reducemotion()
	local states = customhud.groupstate
	for name, g in pairs(customhud.groups) do
		if type(g) == "table" then
			--where the shape goes now: around its elements' red frames, where their own positions and anchors put them
			--(it never moves them), widened for a heading from the side its anchor keeps on them. nil with none showing
			local target = nil
			local bb = bounds[name]
			if bb then
				local _, hw = groupheading(g)
				local fl, fr = fitheading(g, bb[1], bb[3], hw)
				target = customhud_grouprect(g, fl, bb[2], fr, bb[4])
			end
			local key = keys[name] or ""
			local st = states[name]
			if not st then
				--the first time it's drawn (a layout that's just loaded): it's just there, with no ease
				st = {key = key, alpha = 0}
				if target then
					st.rect, st.alpha = target, 1
				end
				states[name] = st
			elseif key ~= st.key then
				--an element started or stopped showing: ease from where the shape was drawn
				st.key = key
				st.anim = {from = st.rect, fromalpha = st.alpha, start = now}
			end
			--where it's going: the target, or (with nothing showing) a point in the middle of where it was
			local to, toalpha = target, 1
			if not to then
				local r = st.rect or {0, 0, 0, 0}
				to, toalpha = {r[1] + r[3]/2, r[2] + r[4]/2, 0, 0}, 0
				if st.anim and st.anim.to0 then
					to = st.anim.to0 --(the same middle point for the whole ease, not one that moves as it shrinks)
				elseif st.anim then
					st.anim.to0 = to
				end
			end
			if not customhud_groupanimated(g) then
				st.anim = nil --(not animated: it's where it goes straight away, shown or not)
			end
			local rect, alpha = to, toalpha
			local anim = st.anim
			if anim then
				local t = (now - anim.start)/CUSTOMHUD_GROUPEASETIME
				if t >= 1 then
					st.anim = nil
				else
					local e = ease_out_quad(math.max(0, t))
					local from = anim.from
					if from == nil or (anim.fromalpha or 0) <= 0 then
						from = {to[1] + to[3]/2, to[2] + to[4]/2, 0, 0} --(it wasn't showing: it grows out of its middle)
					end
					if reduce then
						--(no easing: it's where it goes, and while it fades away it keeps the size it had)
						rect = to
						if toalpha <= 0 and anim.from then
							rect = anim.from
						end
					else
						rect = {}
						for k = 1, 4 do
							rect[k] = from[k] + (to[k] - from[k])*e
						end
					end
					alpha = (anim.fromalpha or 0) + (toalpha - (anim.fromalpha or 0))*e
				end
			end
			st.rect, st.alpha = rect, alpha
			if alpha > 0 then
				drawgroup(name, g, rect, alpha)
				customhud.groupbounds[name] = {rect[1], rect[2], rect[3], rect[4]}
			end
		end
	end
end
customhud.groupbounds = {} --where each group's shape was last drawn, for the Course Maker's preview

local guardedmeasure = guarded(function(el)
	measuring = true
	customhud_drawelement(el)
	measuring = false
end, true)
local guardeddrawgroups = guarded(drawgroups, true)

--drawn by drawHUD, so it follows hudvisible, splitscreen and the levelscreen the same way the default HUD does
function customhud_draw()
	if not customhud_active() then
		return
	end
	--the groups' shapes go behind their elements, so the elements are measured first, then the shapes are drawn, then
	--the elements
	customhud.groupbounds = {}
	if next(customhud.groups) then
		for _, el in ipairs(customhud.elements) do
			guardedmeasure(el)
		end
		measuring = false --(in case one errored while measuring)
		guardeddrawgroups()
	end
	for _, el in ipairs(customhud.elements) do
		guardeddrawelement(el) --(an element that errors shows a notice, and the others are still drawn)
	end
	runcolours = nil --(in case one errored while it was drawn)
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
	if next(customhud.groups) then
		table.insert(lines, '\t"groups": ' .. encodevalue(customhud.groups, "\t") .. ",")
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
	ensuremappackdirectory()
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
	--the tab is in one of two modes, switched with the preview hud / edit hud button at the bottom right (see
	--customhud_togglepreview). Creator mode (previewmode false, the default) is the element editor, with save hud and
	--local asset on the bottom bar. Preview mode replaces the whole editor with the live preview, with hide default hud
	--above it and open folder and refresh data on the bottom bar
	previewmode = false,
	--the editor's frame, in game pixels: the part of the panel the element editor (creator mode) or the preview
	--(preview mode) takes, from frameleft to frameright and from frametop to framebottom. The bottom bar is under it
	frameleft = 10, frameright = 390, frametop = 57, framebottom = 198, barbottomy = 201,
	--the preview, in game pixels (only used while previewmode is on). customhud_previewgeometry works these out to fit
	--the frame, under hide default hud and above the hint
	px = 10, py = 74, pw = 144, ph = 81, ps = 0.36,
	--the editor's column scrolls between viewtop and viewbottom (game pixels), with its scrollbar at barx, at the right
	--of the frame
	viewtop = 72, viewbottom = 198, right = 378, barx = 382,
	scroll = 0,
	--and sideways, when something in it is wider than it (a concat row): its scrollbar goes along the bottom of the
	--frame, at hbary, and the column's bottom moves up to hbarviewbottom to make room
	hscroll = 0, viewright = 381, hbary = 192, hbarviewbottom = 191, fullviewbottom = 198,
	--the column shows from viewleft (inside the panel's border), and the sideways scrollbar runs from hbarx (where the
	--labels start) to hbarright (just before the scrollbar on the right), so both scrollbars stay inside the frame
	viewleft = 7, hbarx = 10, hbarright = 378,
	offsetrows = 0, --how many offset rows there are (always at least 1 once the tab has loaded)
	--the colour fields: which part of the element they colour ("element", "picture", "concat:<row>" or a tag), and
	--each concat row's colour, kept by row so it moves with its row
	colourof = "element",
	concatcolours = {},
}

local ED = customhud_editor

--the editor's text inputs and what they hold (the offset rows' amounts aren't here, see setoffsetrows)
local INPUTS = {"customhudname", "customhudvalue","customhudgroup", "customhudheading", "customhudradius", "customhudpadw", "customhudpadh", "customhudx", "customhudy", "customhudmindigits", "customhudmaxdigits", "customhuddefault", "customhudstep",
	"customhudcolr", "customhudcolg", "customhudcolb", "customhudcola", "customhudcolvar"}
--the colour's own numbers: red, green, blue and alpha (0-255, 255 when left empty)
local COLOURINPUTS = {"customhudcolr", "customhudcolg", "customhudcolb", "customhudcola"}
local fillcolour --(puts the colour of what the colour fields are for into them, further down)

local function setinput(name, s)
	local e = guielements[name]
	if not e then
		return
	end
	e.value = s or ""
	e.cursorpos = string.len(e.value)+1
	e:updatePos()
end

--puts a text input's cursor at pos (1 is before the first character) and scrolls it so the cursor shows, the same way
--typing does (input_keepcursorvisible in gui.lua)
local function setcursor(e, pos)
	local len = string.len(e.value)
	e.cursorpos = math.max(1, math.min(pos, len+1))
	if (e.height or 1) > 1 then
		return
	end
	e.textoffset = math.max(math.min(e.cursorpos-1, e.textoffset or 0), 0)
	e.textoffset = math.max(e.textoffset, e.cursorpos-e.width)
	e.textoffset = math.max(0, math.min(e.textoffset, len+1-e.width))
	if (e.maxlength or 0) > 0 then
		e.textoffset = math.max(0, math.min(e.textoffset, e.maxlength-e.width))
	end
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

--the value as the value field shows it. A key written as a list in the file is a variable, so it shows as its tag,
--<var=mariolives[1]>: plain text in the field is always just text
local function valuetext(el)
	local v = el.value
	if type(v) == "table" then
		if #v == 0 then
			return ""
		end
		return "<var=" .. customhud_keytext(v) .. ">"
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

--an element's name, or nil without one (a name that's only spaces counts as none)
local function elementname(el)
	if el.name ~= nil and tostring(el.name):match("%S") then
		return tostring(el.name)
	end
	return nil
end

--the element dropdown's entries: "1 coins" for an element called coins, "2 element" for one without a name. The value
--isn't in them, so typing in the value field doesn't change the list
local function elementlabels()
	local entries = {}
	local maxchars = 17
	if guielements["customhudelement"] then
		maxchars = guielements["customhudelement"].width
	end
	for i, el in ipairs(customhud.elements) do
		local s = i .. " " .. (elementname(el) or TEXT["element"] or "element")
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

------------------------------------------------------------
-- course maker: offset rows and the scrolling column
------------------------------------------------------------

local function dropdownfunc(name)
	return function(i)
		guielements[name].var = i
	end
end

--the names of offset row i's method dropdown, amount input, x, up and down
local function offsetnames(i)
	return "customhudoffsetmethod" .. i, "customhudoffset" .. i, "customhudoffsetx" .. i, "customhudoffsetup" .. i, "customhudoffsetdown" .. i
end

--the names of offset row i's concat entry and its start/end/both dropdown. A row shows these instead of its method and
--amount while the offsets concat (the string type, or convert to string)
local parsevalue --(the value field's text as a value, further down)

local function concatnames(i)
	return "customhudconcat" .. i, "customhudconcatat" .. i
end

--every element of offset row i, both kinds, then x, up and down
local function rownames(i)
	local m, a, x, u, d = offsetnames(i)
	local c, at = concatnames(i)
	return {m, a, c, at, x, u, d}
end

--the names of if row i's and/or dropdown (rows after the first), value entry, operator dropdown, compare entry,
--x, up, down, open-paren and close-paren
function COND.ifnames(i)
	return "customhudifjoin" .. i, "customhudifvalue" .. i, "customhudifop" .. i, "customhudifcompare" .. i,
		"customhudifx" .. i, "customhudifup" .. i, "customhudifdown" .. i, "customhudifopen" .. i, "customhudifclose" .. i
end

--every element of if row i
function COND.ifrownames(i)
	return {COND.ifnames(i)}
end

--switches an element off without leaving a list open or a cursor typing in it
local function switchoff(e)
	if not e then
		return
	end
	if e.type == "dropdown" and e.extended then
		e:close()
	end
	if e.type == "input" and e.inputting then
		e.inputting = false
		typingintextinput = false
	end
	e.active = false
end

--every element that scrolls with the left column, with where it is when the column isn't scrolled (set by layout)
ED.pos = {}
ED.rowlabels = {} --{text key, y, offset}: the labels left of the fields
ED.glyphs = {} --{text, x, y}: the "-" between the digits and the "*" before the round step
ED.contentbottom = 198
--slides going on after an offset row was taken out: everything from cut down (in the column's own coordinates) is drawn
--dy pixels lower, less and less as the slide eases out, so it moves up into the gap. See customhud_removeoffset
ED.slides = {}
CUSTOMHUD_OFFSETSLIDETIME = 0.25 --how long the rows under a removed offset take to move up, in seconds

--how much lower than where it goes something at y (unscrolled) is drawn right now, for the slides going on
local function slideoffset(y)
	local now = love.timer.getTime()
	local dy = 0
	for _, slide in ipairs(ED.slides) do
		if y >= slide.cut then
			local t = (now - slide.start)/CUSTOMHUD_OFFSETSLIDETIME
			if t < 1 then
				dy = dy + slide.dy*(1 - ease_out_quad(t))
			end
		end
	end
	return dy
end

--works out where every row goes, from the number of offset rows: value, the offset rows, the + button under them,
--then type, pos, digits, fallback and round. Every row is 14 game pixels tall
local function layout()
	local cx = ED.cx or 70
	local pos, labels, glyphs = {}, {}, {}
	local y = 73
	pos.customhudname = y --the element's name, for the picker
	labels[#labels+1] = {"name", y+2, nil, true}
	y = y + 14
	pos.customhudediting = y+1 --what the formatting fields edit: the element, or one of its tags
	labels[#labels+1] = {"edit", y+2}
	y = y + 14
	pos.customhudvalue = y
	labels[#labels+1] = {"value", y+2, nil, true}
	y = y + 14
	pos.customhudtostring = y+2 --the convert to string checkbox, under the value
	for i = 1, ED.offsetrows do
		y = y + 14
		local m, a, x, u, d = offsetnames(i)
		local c, at = concatnames(i)
		pos[m], pos[a], pos[x], pos[u], pos[d] = y+1, y, y, y, y
		pos[c], pos[at] = y, y+1
		if i == 1 then
			labels[#labels+1] = {"offset", y+2, true}
		end
	end
	y = y + 14
	pos.customhudoffsetadd = y
	y = y + 14
	pos.customhudtype, pos.customhudalign = y+1, y+1
	labels[#labels+1] = {"type", y+2, nil, true}
	y = y + 14
	pos.customhudx, pos.customhudy = y, y
	labels[#labels+1] = {"pos", y+2, nil, true}
	--the if rows: [value][operator][compare][x], the first labelled "if" and every other one starting with its and/or
	--dropdown where the labels go. + and and + or under them add a row joined that way
	ED.ifrowy = {}
	for i = 1, ED.ifrows or 0 do
		y = y + 14
		local j, v, o, c, x, u, d, op, cl = COND.ifnames(i)
		pos[j], pos[v], pos[o], pos[c], pos[x] = y+1, y, y+1, y, y
		pos[u], pos[d], pos[op], pos[cl] = y, y, y, y
		ED.ifrowy[i] = y
		if i == 1 then
			labels[#labels+1] = {"if", y+2, nil, true}
		end
	end
	y = y + 14
	pos.customhudifand, pos.customhudifor = y, y
	--the colour: which part of the element it's for, whether it's a variable's, then its numbers (or the variable)
	y = y + 14
	pos.customhudcolourof = y+1
	labels[#labels+1] = {"color", y+2}
	y = y + 14
	pos.customhudcolourvar = y+2
	y = y + 14
	pos.customhudcolr, pos.customhudcolg, pos.customhudcolb, pos.customhudcola, pos.customhudcolvar = y, y, y, y, y
	labels[#labels+1] = {"rgba", y+2} --("value" while the colour is a variable's)
	--the element's group, then that group's settings (shared by every element in it)
	y = y + 14
	pos.customhudgroup = y
	labels[#labels+1] = {"group", y+2, nil, true}
	y = y + 14
	pos.customhudshape = y+1
	labels[#labels+1] = {"shape", y+2, nil, true, true}
	y = y + 14
	pos.customhudradius = y --(the rounded shape's corner radius: greyed out for the other shapes)
	labels[#labels+1] = {"radius", y+2, nil, true, true, true}
	y = y + 14
	pos.customhudgroupanchor = y+1
	labels[#labels+1] = {"anchor", y+2, nil, true, true}
	y = y + 14
	pos.customhudheadinganchor, pos.customhudheading = y+1, y --(where the heading sits, then its text)
	labels[#labels+1] = {"heading", y+2, nil, true, true}
	y = y + 14
	pos.customhudpadw, pos.customhudpadh = y, y
	labels[#labels+1] = {"padding", y+2, nil, true, true}
	glyphs[#glyphs+1] = {"x", cx+31, y+2, true}
	y = y + 14
	pos.customhudgroupanimated = y+2 --(a checkbox at the left edge, like variable color: its label is its own)
	y = y + 14
	pos.customhudmindigits, pos.customhudmaxdigits = y, y
	labels[#labels+1] = {"digits", y+2}
	glyphs[#glyphs+1] = {"-", cx+31, y+2}
	y = y + 14
	pos.customhuddefault = y
	labels[#labels+1] = {"fallback", y+2}
	y = y + 14
	pos.customhudround, pos.customhudstep = y+1, y
	labels[#labels+1] = {"round", y+3}
	glyphs[#glyphs+1] = {"*", cx+58, y+3}
	ED.pos, ED.rowlabels, ED.glyphs = pos, labels, glyphs
	ED.contentbottom = y + 13
	ED.placedscroll = nil --(placed again on the next update)
end

--how far right the widest thing in the column reaches (game pixels, not scrolled): the end of a concat row or a number
--row, or of the convert to string checkbox's label
local function contentright()
	local r = ED.right
	if ED.offsetmode == "concat" then
		r = math.max(r, (ED.concatxx or 0) + 13)
	else
		r = math.max(r, (ED.numberxx or 0) + 13)
	end
	local cb = guielements["customhudtostring"]
	if cb and cb.text then
		r = math.max(r, 10 + 10 + utf8.len(cb.text)*8)
	end
	local vb = guielements["customhudcolourvar"]
	if vb and vb.text then
		r = math.max(r, 10 + 10 + utf8.len(vb.text)*8)
	end
	local ab = guielements["customhudgroupanimated"]
	if ab and ab.text then
		r = math.max(r, 10 + 10 + utf8.len(ab.text)*8)
	end
	r = math.max(r, (ED.colourright or 0) + 3) --(the four colour numbers)
	if (ED.ifrows or 0) > 0 then
		r = math.max(r, (ED.ifdownx or ((ED.ifxx or 0)+28)) + 13) --(an if row's down arrow)
	end
	return r
end

--how far the column can scroll sideways, in game pixels
local function tabhscrollrange()
	return math.max(0, contentright() - ED.viewright)
end

--how far the left column can scroll, in game pixels
local function tabscrollrange()
	return math.max(0, ED.contentbottom - ED.viewbottom)
end

--moves every scrolled element to where the scroll (and any slide going on) puts it, up and down and sideways. Each
--element's x when the column isn't scrolled sideways is kept in its basex
local function placeall()
	local scroll = ED.scroll or 0
	local hscroll = ED.hscroll or 0
	local now = love.timer.getTime()
	for i = #ED.slides, 1, -1 do
		if now - ED.slides[i].start >= CUSTOMHUD_OFFSETSLIDETIME then
			table.remove(ED.slides, i)
			ED.placedscroll = nil --(placed once more, with the slide over)
		end
	end
	for name, by in pairs(ED.pos) do
		local e = guielements[name]
		if e then
			if e.basex == nil then
				e.basex = e.x
			end
			e.x = e.basex - hscroll
			e.y = by - scroll + slideoffset(by)
			if e.type == "dropdown" and not e.extended then
				e:updatePos() --(works out again whether its list fits under it)
			end
		end
	end
	ED.placedscroll = scroll
end

--the scrollbar's handle is as tall as the part of the column that shows, at least 30 game pixels, the same as a long
--dropdown's. Keeps the column scrolled by the same number of pixels when the content grows or shrinks
local function updatetabbar()
	local bar = guielements["customhudscroll"]
	if not bar then
		return
	end
	local range = tabscrollrange()
	local view = ED.viewbottom - ED.viewtop
	if range ~= ED.barrange then
		ED.barrange = range
		local handle = math.min(view, math.max(30, math.min(1, view/(range+view))*view))
		bar.height = handle
		bar.yrange = view - handle
		bar.scrollstep = math.max(0.0001, 73/math.max(range, 1)) --a wheel notch moves DROPDOWN_WHEEL_PIXELS screen pixels
		bar.wheelanim = nil
		if range > 0 then
			bar.value = math.max(0, math.min(1, (ED.scroll or 0)/range))
		else
			bar.value = 0
		end
	end
	ED.scroll = bar.value*range
end

--the sideways scrollbar along the bottom of the column, the same way: its handle is as wide as the part that shows,
--at least 30 game pixels
local function updatetabhbar()
	local bar = guielements["customhudhscroll"]
	if not bar then
		return
	end
	local range = tabhscrollrange()
	local view = ED.viewright - ED.viewleft --how much of the fields shows across
	local track = ED.hbarright - ED.hbarx
	if range ~= ED.hbarrange then
		ED.hbarrange = range
		local handle = math.min(track, math.max(30, math.min(1, view/(range+view))*track))
		bar.width = handle
		bar.xrange = track - handle
		bar.scrollstep = math.max(0.0001, 73/math.max(range, 1))
		bar.wheelanim = nil
		if range > 0 then
			bar.value = math.max(0, math.min(1, (ED.hscroll or 0)/range))
		else
			bar.value = 0
		end
	end
	ED.hscroll = bar.value*range
end

--makes or removes offset rows so there are n of them (at least 1). New rows start on the method with index method
--(1, none, by default) and no amount
local function setoffsetrows(n, method)
	n = math.max(1, n)
	local old = ED.offsetrows or 0
	for i = old+1, n do
		local m, a, x, u, d = offsetnames(i)
		local c, at = concatnames(i)
		guielements[m] = guielement:new("dropdown", ED.cx, 0, 8, dropdownfunc(m), method or 1, unpack(CUSTOMHUD_OFFSETS))
		guielements[a] = COND.input(ED.cx+82, 0, ED.offsetamountw or 3, nil, "", 12)
		guielements[c] = COND.input(ED.cx, 0, ED.concatw or 4, nil, "", 200) --(room for a few tags)
		guielements[at] = guielement:new("dropdown", ED.concatatx or ED.cx+50, 0, 5, dropdownfunc(at), indexof(CUSTOMHUD_CONCATATS, "end", 2), unpack(CUSTOMHUD_CONCATATS))
		guielements[x] = guielement:new("button", ED.numberxx or 0, 0, "x", customhud_removeoffset, 1, {i})
		guielements[x].textcolor = {200, 0, 0}
		guielements[u] = guielement:new("button", (ED.numberxx or 0)+14, 0, "↑", customhud_moveoffset, 1, {i, -1})
		guielements[d] = guielement:new("button", (ED.numberxx or 0)+28, 0, "↓", customhud_moveoffset, 1, {i, 1})
		for _, name in ipairs(rownames(i)) do
			guielements[name].active = false
		end
	end
	for i = n+1, old do
		for _, name in ipairs(rownames(i)) do
			switchoff(guielements[name])
			guielements[name] = nil
		end
	end
	ED.offsetrows = n
	layout()
end

--which kind of offsets the rows are for right now: "concat" with the string or image type (an image's concats are
--text drawn beside it), or with convert to string ticked, otherwise "number"
--the type the editor goes by: the type dropdown's, or with auto, the type the element's value is detected as ("auto"
--while it's unrecognised)
local function editortype()
	local vt = CUSTOMHUD_TYPES[guielements["customhudtype"].var]
	if vt == "auto" then
		local el = selectedelement()
		return (el and customhud_detecttype(el)) or "auto"
	end
	return vt
end

local function currentmode()
	if ED.editing then
		return "number" --(a tag's offsets are always number offsets)
	end
	local vt = editortype()
	if vt == "string" or vt == "image" then
		return "concat" --(an image's concats are text drawn beside it)
	elseif guielements["customhudtostring"].var == true then
		return "concat"
	end
	return "number"
end

--the offsets of one kind ("concat" or "number") in a valueoffset
local function offsetsofmode(o, mode)
	local list = {}
	for _, offset in ipairs(customhud_offsetlist(o)) do
		if (offset[1] == "concat") == (mode == "concat") then
			list[#list+1] = offset
		end
	end
	return list
end

--a concat entry's text as a concat key: always a text of its own, {text = "..."}, exactly as typed (spaces, quotes
--and all). Variables go in it as <var=key> tags. nil for an empty entry
local function concatkey(text)
	if text == "" then
		return nil
	end
	return {text = text}
end

--a concat key as its entry shows it: a text as it is, and a variable key from an older layout as a <var=key> tag
local function concatentrytext(key)
	if customhud_concatisliteral(key) then
		return tostring(key.text)
	end
	return "<var=" .. valuetext({value = key}) .. ">"
end

--empties offset row i: none and no amount, no concat key and end
local function clearrow(i)
	local m, a = offsetnames(i)
	local c, at = concatnames(i)
	guielements[m].var = 1
	setinput(a, "")
	guielements[a].lastgood = nil
	setinput(c, "")
	guielements[at].var = indexof(CUSTOMHUD_CONCATATS, "end", 2)
end

--puts a list of offsets of the rows' kind (ED.offsetmode) into the rows (one empty row for an empty list)
local function filloffsets(list)
	ED.slides = {} --(the rows are put back from scratch, so nothing is mid-slide)
	ED.concatcolours = {}
	setoffsetrows(#list)
	for i = 1, ED.offsetrows do
		clearrow(i)
		local m, a = offsetnames(i)
		local c, at = concatnames(i)
		local o = list[i]
		if o and o[1] == "concat" then
			setinput(c, concatentrytext(o[2]))
			guielements[at].var = indexof(CUSTOMHUD_CONCATATS, o[3], 2)
			if customhud_concatisliteral(o[2]) then
				ED.concatcolours[i] = o[2].color
			end
		elseif o then
			guielements[m].var = indexof(CUSTOMHUD_OFFSETS, o[1], 1)
			setinput(a, numtext(o[2]))
			guielements[a].lastgood = o[2]
		end
	end
end

--the element's offsets with the rows read into them: the rows give the offsets of their kind, and the other kind's
--(left from before the type or convert to string changed) are kept as they are, for when it changes back.
--Number rows on none are left out, and a half-typed amount ("-", ".") keeps the last one the row had. Concat rows
--without a key are left out
local function readoffsets(el)
	local concat = (ED.offsetmode == "concat")
	local list = {}
	for _, o in ipairs(customhud_offsetlist(el.valueoffset)) do
		if (o[1] == "concat") ~= concat then
			list[#list+1] = o
		end
	end
	for i = 1, ED.offsetrows do
		local m, a = offsetnames(i)
		local c, at = concatnames(i)
		if concat then
			local key = concatkey(guielements[c].value)
			if key ~= nil then
				key.color = ED.concatcolours[i] --(the row's own colour, see the colour fields)
			end
			if key ~= nil and key ~= "" then
				list[#list+1] = {"concat", key, CUSTOMHUD_CONCATATS[guielements[at].var] or "end"}
			end
		else
			local method = CUSTOMHUD_OFFSETS[guielements[m].var]
			local e = guielements[a]
			local amount = tonumber(e.value)
			if amount then
				e.lastgood = amount
			elseif e.value:match("^%s*$") then
				e.lastgood = nil
			else
				amount = e.lastgood
			end
			if method and method ~= "none" then
				if customhud_offsetunary(method) then
					amount = nil
				end
				list[#list+1] = {method, amount}
			end
		end
	end
	return list
end

--the + under the offset rows: a new row at the end, on add (or an empty concat at the end)
function customhud_addoffset()
	ED.slides = {} --(the new row moves everything under the rows down, so slides going on finish straight away)
	setoffsetrows(ED.offsetrows+1, indexof(CUSTOMHUD_OFFSETS, "add", 1))
	ED.barrange = nil
end

--a row's x: takes that row's offset out, and the rows under it (and everything under them) move up into the gap, easing
--out (ease_out_quad) over CUSTOMHUD_OFFSETSLIDETIME. The last row left is only emptied
function customhud_removeoffset(i)
	local n = ED.offsetrows
	if i < 1 or i > n then
		return
	end
	if n == 1 then
		clearrow(1)
		ED.concatcolours[1] = nil
		return
	end
	--the rows' colours move up with them, and so do the colour fields when they're for a row under this one
	for j = i, n-1 do
		ED.concatcolours[j] = ED.concatcolours[j+1]
	end
	ED.concatcolours[n] = nil
	local colouring = tonumber(tostring(ED.colourof):match("^concat:(%d+)$"))
	if colouring == i then
		ED.colourof = "element"
		ED.colourkey = nil
		fillcolour(selectedelement())
	elseif colouring and colouring > i then
		ED.colourof = "concat:" .. (colouring-1)
		ED.colourkey = nil
	end
	--the row's own elements go
	for _, name in ipairs(rownames(i)) do
		switchoff(guielements[name])
	end
	local cut = ED.pos[(select(2, offsetnames(i)))] --where the row was: everything from here down moves up
	--the rows under it take the numbers one smaller. (They're put over the existing keys, then the last row's keys are
	--cleared, so no new key is made in guielements while the editor goes through it for this click)
	for j = i, n-1 do
		local namesj, namesk = rownames(j), rownames(j+1)
		for k = 1, #namesj do
			guielements[namesj[k]] = guielements[namesk[k]]
		end
		local mj, _, xj, uj, dj = offsetnames(j)
		local _, atj = concatnames(j)
		guielements[mj].func = dropdownfunc(mj) --(a dropdown's function sets it by its name)
		guielements[atj].func = dropdownfunc(atj)
		guielements[xj].arguments = {j}
		guielements[uj].arguments = {j, -1}
		guielements[dj].arguments = {j, 1}
	end
	for _, name in ipairs(rownames(n)) do
		guielements[name] = nil
	end
	ED.offsetrows = n-1
	--a slide already going on further down is moved up with the rest
	for _, slide in ipairs(ED.slides) do
		if slide.cut > cut then
			slide.cut = slide.cut - 14
		end
	end
	if not accessibility_reducemotion() then
		table.insert(ED.slides, {cut = cut, dy = 14, start = love.timer.getTime()})
	end
	layout()
	ED.barrange = nil
end

--swaps offset row i with the one above (dir -1) or below (dir 1)
function customhud_moveoffset(i, dir)
	local n = ED.offsetrows or 0
	local j = i + (dir or 0)
	if i < 1 or i > n or j < 1 or j > n or j == i then
		return
	end
	--swap the gui elements between the two rows, then fix their callbacks and numbers
	local namesi, namesj = rownames(i), rownames(j)
	for k = 1, #namesi do
		guielements[namesi[k]], guielements[namesj[k]] = guielements[namesj[k]], guielements[namesi[k]]
	end
	ED.concatcolours[i], ED.concatcolours[j] = ED.concatcolours[j], ED.concatcolours[i]
	for _, idx in ipairs({i, j}) do
		local m, _, x, u, d = offsetnames(idx)
		local _, at = concatnames(idx)
		guielements[m].func = dropdownfunc(m)
		guielements[at].func = dropdownfunc(at)
		guielements[x].arguments = {idx}
		guielements[u].arguments = {idx, -1}
		guielements[d].arguments = {idx, 1}
	end
	--keep colour-of pointing at the same concat row after the swap
	local colouring = tonumber(tostring(ED.colourof):match("^concat:(%d+)$"))
	if colouring == i then
		ED.colourof = "concat:" .. j
	elseif colouring == j then
		ED.colourof = "concat:" .. i
	end
	layout()
	ED.barrange = nil
end

function customhud_toggletostring(var)
	guielements["customhudtostring"].var = (var == true)
end

------------------------------------------------------------
-- course maker: if rows
------------------------------------------------------------

--what the operator dropdown shows: the symbols, then exists and not exists in the open language
function COND.conditionoplabels()
	local labels = {}
	for i, op in ipairs(CUSTOMHUD_CONDITIONOPS) do
		if op == "exists" then
			labels[i] = TEXT["exists"] or "exists"
		elseif op == "notexists" then
			labels[i] = TEXT["not exists"] or "not exists"
		else
			labels[i] = CUSTOMHUD_CONDITIONSYMBOLS[op]
		end
	end
	return labels
end

--what the and/or dropdown shows, in the open language
function COND.conditionjoinlabels()
	return {TEXT["and"] or "and", TEXT["or"] or "or"}
end

--a side of a row as its entry shows it: a key written as a list as its tag, a number as it is, and a text as it is
function COND.conditiontext(v)
	if type(v) == "table" then
		if #v == 0 then
			return ""
		end
		return "<var=" .. customhud_keytext(v) .. ">"
	elseif v == nil then
		return ""
	elseif type(v) == "number" then
		return numtext(v)
	end
	return tostring(v)
end

--an entry's text as a side of a row: a whole tag is a variable, kept whole (spaces around it taken off). A compare
--that's a plain number is saved as that number. Anything else is a text of its own, exactly as it's typed
function COND.conditionvalue(s, compare)
	local trimmed = s:match("^%s*(.-)%s*$")
	if customhud_animnumbername(trimmed) or customhud_varkey(trimmed) ~= nil then
		return trimmed
	end
	if compare and tonumber(trimmed) and trimmed ~= "" then
		return tonumber(trimmed)
	end
	return s
end

--a bracket button's text: the open bracket with its count after it, "(2", and the close bracket with its count before
--it, "2)". Without a count (0), just the bracket
function COND.parentext(which, n)
	if which == "close" then
		return (n or 0) > 0 and (n .. ")") or ")"
	end
	return (n or 0) > 0 and ("(" .. n) or "("
end

--sets a bracket button's count, and its text and width with it, so the button grows to fit its count
function COND.setparen(e, which, n)
	if not e then
		return
	end
	e.count = math.max(0, n or 0)
	e.text = COND.parentext(which, e.count)
	e.width = utf8.len(e.text)*8
end

--puts every if row's parts in place sideways, going by how wide the bracket buttons are now. The open brackets get a
--column as wide as the widest one, and each sits at the right of it, against its value field. The close brackets get
--a column as wide as the widest one too, and each sits at the left of it, against the compare field. So a bracket
--with a count grows away from its expression, and the rows stay lined up
function COND.placeifrows()
	if not ED.cx then
		return
	end
	local function drawn(e) --(how wide gui.lua draws a button)
		return 3 + e.width + (e.space or 0)*2
	end
	local openw, closew = 13, 13 --(a bracket without a count)
	for i = 1, ED.ifrows or 0 do
		local _, _, _, _, _, _, _, op, cl = COND.ifnames(i)
		if guielements[op] then
			openw = math.max(openw, drawn(guielements[op]))
		end
		if guielements[cl] then
			closew = math.max(closew, drawn(guielements[cl]))
		end
	end
	ED.ifopenx = ED.cx
	ED.ifvaluex = ED.cx + openw + 4
	ED.ifopx = ED.ifvaluex + (ED.ifvaluew or 6)*8+5 + 4
	ED.ifcmpx = ED.ifopx + (ED.ifopw or 2)*8+13 + 4
	ED.ifclosex = ED.ifcmpx + (ED.ifcmpw or 5)*8+5 + 4
	ED.ifxx = ED.ifclosex + closew + 3
	ED.ifupx = ED.ifxx + 14
	ED.ifdownx = ED.ifxx + 28
	local function put(name, x)
		local e = guielements[name]
		if e then
			e.basex = x
			e.x = x - (ED.hscroll or 0)
		end
	end
	for i = 1, ED.ifrows or 0 do
		local _, v, o, c, x, u, d, op, cl = COND.ifnames(i)
		if guielements[op] then
			put(op, ED.ifvaluex - 4 - drawn(guielements[op]))
		end
		put(v, ED.ifvaluex)
		put(o, ED.ifopx)
		put(c, ED.ifcmpx)
		put(cl, ED.ifclosex)
		put(x, ED.ifxx)
		put(u, ED.ifupx)
		put(d, ED.ifdownx)
	end
end

--makes or removes if rows so there are n of them (at least 1). New rows start on equal, joined with join ("and" by
--default), with nothing typed
function COND.setconditionrows(n, join)
	n = math.max(1, n)
	local old = ED.ifrows or 0
	for i = old+1, n do
		local j, v, o, c, x, u, d, op, cl = COND.ifnames(i)
		guielements[j] = guielement:new("dropdown", 10, 0, ED.ifjoinw or 3, dropdownfunc(j), indexof(CUSTOMHUD_CONDITIONJOINS, join or "and", 1), unpack(COND.conditionjoinlabels()))
		guielements[op] = guielement:new("button", ED.ifopenx or ED.cx, 0, "(", customhud_togglegroup, 1, {i, "open"})
		guielements[op].count = 0
		guielements[v] = COND.input(ED.ifvaluex or ED.cx, 0, ED.ifvaluew or 6, nil, "", 100)
		guielements[o] = guielement:new("dropdown", ED.ifopx or ED.cx, 0, ED.ifopw or 2, dropdownfunc(o), 1, unpack(COND.conditionoplabels()))
		guielements[c] = COND.input(ED.ifcmpx or ED.cx, 0, ED.ifcmpw or 5, nil, "", 100)
		guielements[cl] = guielement:new("button", ED.ifclosex or ED.cx, 0, ")", customhud_togglegroup, 1, {i, "close"})
		guielements[cl].count = 0
		guielements[x] = guielement:new("button", ED.ifxx or 0, 0, "x", customhud_removecondition, 1, {i})
		guielements[x].textcolor = {200, 0, 0}
		guielements[u] = guielement:new("button", ED.ifupx or ((ED.ifxx or 0)+14), 0, "↑", customhud_movecondition, 1, {i, -1})
		guielements[d] = guielement:new("button", ED.ifdownx or ((ED.ifxx or 0)+28), 0, "↓", customhud_movecondition, 1, {i, 1})
		for _, name in ipairs(COND.ifrownames(i)) do
			guielements[name].active = false
		end
	end
	for i = n+1, old do
		for _, name in ipairs(COND.ifrownames(i)) do
			switchoff(guielements[name])
			guielements[name] = nil
		end
	end
	ED.ifrows = n
	COND.placeifrows()
	layout()
end

--empties if row i: nothing typed, equal, and
function COND.clearconditionrow(i)
	local j, v, o, c, x, u, d, op, cl = COND.ifnames(i)
	guielements[j].var = 1
	setinput(v, "")
	guielements[o].var = 1
	setinput(c, "")
	COND.setparen(guielements[op], "open", 0)
	COND.setparen(guielements[cl], "close", 0)
end

--puts an element's if rows into the rows (one empty row without any)
function COND.fillconditions(el)
	local rows = {}
	if el then
		rows = customhud_conditionrows(el["if"])
	end
	COND.setconditionrows(#rows)
	for i = 1, ED.ifrows do
		COND.clearconditionrow(i)
		local row = rows[i]
		if row then
			local j, v, o, c, x, u, d, op, cl = COND.ifnames(i)
			setinput(v, COND.conditiontext(row.value))
			guielements[o].var = indexof(CUSTOMHUD_CONDITIONOPS, row.op, 1)
			if not customhud_conditionunary(row.op) then
				setinput(c, COND.conditiontext(row.compare))
			end
			guielements[j].var = indexof(CUSTOMHUD_CONDITIONJOINS, row.join or "and", 1)
			COND.setparen(guielements[op], "open", row.open or 0)
			COND.setparen(guielements[cl], "close", row.close or 0)
		end
	end
	COND.placeifrows()
end

--the rows as an element's if: [value, operator, compare] for each row with a value (exists and notexists without
--the compare), with "and" or "or" between them. nil without any
function COND.readconditions()
	local list = {}
	for i = 1, ED.ifrows or 0 do
		local j, v, o, c, x, u, d, opb, clb = COND.ifnames(i)
		local typed = guielements[v].value
		if typed:match("%S") then
			local op = CUSTOMHUD_CONDITIONOPS[guielements[o].var] or "equal"
			local row = {COND.conditionvalue(typed, false), op}
			if not customhud_conditionunary(op) then
				row[3] = COND.conditionvalue(guielements[c].value, true)
			end
			if #list > 0 then
				list[#list+1] = CUSTOMHUD_CONDITIONJOINS[guielements[j].var] or "and"
			end
			local oc = (guielements[opb] and guielements[opb].count) or 0
			local cc = (guielements[clb] and guielements[clb].count) or 0
			for _ = 1, oc do
				list[#list+1] = "("
			end
			list[#list+1] = row
			for _ = 1, cc do
				list[#list+1] = ")"
			end
		end
	end
	if #list == 0 then
		return nil
	end
	return list
end

--whether if row i's compare is used: not with exists or notexists
function customhud_conditioncompareused(i)
	local _, _, o = COND.ifnames(i)
	if not guielements[o] then
		return false
	end
	return not customhud_conditionunary(CUSTOMHUD_CONDITIONOPS[guielements[o].var])
end

--+ and and + or under the rows: a new row at the end, joined that way
function customhud_addcondition(join)
	ED.slides = {} --(the new row moves everything under the rows down, so slides going on finish straight away)
	COND.setconditionrows((ED.ifrows or 0)+1, join)
	ED.barrange = nil
end

--a row's x: takes that row out, and the rows under it (and everything under them) move up into the gap, easing out
--over CUSTOMHUD_OFFSETSLIDETIME, the same as an offset row. The last row left is only emptied
function customhud_removecondition(i)
	local n = ED.ifrows or 0
	if i < 1 or i > n then
		return
	end
	if n == 1 then
		COND.clearconditionrow(1)
		COND.placeifrows()
		return
	end
	for _, name in ipairs(COND.ifrownames(i)) do
		switchoff(guielements[name])
	end
	local cut = ED.pos[(select(2, COND.ifnames(i)))] --where the row was: everything from here down moves up
	--the rows under it take the numbers one smaller (put over the existing keys, then the last row's keys are cleared,
	--so no new key is made in guielements while the editor goes through it for this click)
	for j = i, n-1 do
		local namesj, namesk = COND.ifrownames(j), COND.ifrownames(j+1)
		for k = 1, #namesj do
			guielements[namesj[k]] = guielements[namesk[k]]
		end
		local jj, _, oj, _, xj, uj, dj, opj, clj = COND.ifnames(j)
		guielements[jj].func = dropdownfunc(jj)
		guielements[oj].func = dropdownfunc(oj)
		guielements[xj].arguments = {j}
		guielements[uj].arguments = {j, -1}
		guielements[dj].arguments = {j, 1}
		guielements[opj].arguments = {j, "open"}
		guielements[clj].arguments = {j, "close"}
	end
	for _, name in ipairs(COND.ifrownames(n)) do
		guielements[name] = nil
	end
	ED.ifrows = n-1
	for _, slide in ipairs(ED.slides) do
		if slide.cut > cut then
			slide.cut = slide.cut - 14
		end
	end
	if not accessibility_reducemotion() then
		table.insert(ED.slides, {cut = cut, dy = 14, start = love.timer.getTime()})
	end
	COND.placeifrows() --(the rows that are left may have narrower brackets)
	layout()
	ED.barrange = nil
end

--swaps if row i with the one above (dir -1) or below (dir 1), keeping its join, parens and values
function customhud_movecondition(i, dir)
	local n = ED.ifrows or 0
	local j = i + (dir or 0)
	if i < 1 or i > n or j < 1 or j > n or j == i then
		return
	end
	local namesi, namesj = COND.ifrownames(i), COND.ifrownames(j)
	for k = 1, #namesi do
		guielements[namesi[k]], guielements[namesj[k]] = guielements[namesj[k]], guielements[namesi[k]]
	end
	for _, idx in ipairs({i, j}) do
		local jj, _, oj, _, xj, uj, dj, opj, clj = COND.ifnames(idx)
		guielements[jj].func = dropdownfunc(jj)
		guielements[oj].func = dropdownfunc(oj)
		guielements[xj].arguments = {idx}
		guielements[uj].arguments = {idx, -1}
		guielements[dj].arguments = {idx, 1}
		guielements[opj].arguments = {idx, "open"}
		guielements[clj].arguments = {idx, "close"}
	end
	COND.placeifrows() --(each row's brackets keep their widths, but sit against their own row's fields)
	layout()
	ED.barrange = nil
end

--steps the open or close paren count on if row i. Left click adds 1 with no upper limit.
--Right click steps down by 1 and does nothing when the count is already 0 (dir is -1).
--dir 0 clears the count (Ctrl+right click).
function customhud_togglegroup(i, which, dir)
	local _, _, _, _, _, _, _, op, cl = COND.ifnames(i)
	local e = (which == "close") and guielements[cl] or guielements[op]
	if not e then
		return
	end
	local count = e.count or 0
	if dir == 0 then
		if count <= 0 then
			return
		end
		e.count = 0
	elseif dir == -1 then
		if count <= 0 then
			return
		end
		e.count = count - 1
	else
		e.count = count + 1
	end
	--the button grows to fit its count (or shrinks back), and the row's fields move along with it
	COND.setparen(e, which, e.count)
	COND.placeifrows()
end

--shows and hides the if rows' parts: the first row has no and/or, and exists and notexists have no compare. Greyed out
--(switched off) while a tag is being edited, since they're the element's
function COND.updateconditionfields(has)
	local on = has and not ED.editing
	local function set(name, show)
		local e = guielements[name]
		if not e then
			return
		end
		if show then
			e.active = true
		elseif e.active or e.inputting or e.extended then
			switchoff(e)
		end
	end
	for i = 1, ED.ifrows or 0 do
		local j, v, o, c, x, u, d, op, cl = COND.ifnames(i)
		set(j, on and i > 1)
		set(v, on)
		set(o, on)
		set(c, on and customhud_conditioncompareused(i))
		set(x, on)
		set(u, on and i > 1)
		set(d, on and i < (ED.ifrows or 0))
		set(op, on)
		set(cl, on)
	end
	set("customhudifand", on)
	set("customhudifor", on)
end

--what the formatting fields (offsets, digits, fallback and round) are editing: the element, or the
--settings of the tag picked in the edit dropdown (an empty table while that tag has none)
local function edittarget(el)
	if ED.editing then
		return customhud_tagsettings(el, ED.editing) or {}
	end
	return el
end

--the elements only the element has (not a tag): they're greyed out while a tag is being edited
local ELEMENTONLY = {"customhudname", "customhudvalue","customhudtype", "customhudalign", "customhudx", "customhudy", "customhudlocal", "customhudtostring", "customhudgroup"}

--puts the formatting of t (the element, or a tag's settings) into the formatting fields
local function fillformatting(t)
	setinput("customhudmindigits", numtext(tonumber(t.mindigits)))
	setinput("customhudmaxdigits", numtext(tonumber(t.maxdigits)))
	if t.default ~= nil then
		setinput("customhuddefault", tostring(t.default))
	else
		setinput("customhuddefault", "")
	end
	local mode, step = customhud_roundspec(t.round)
	guielements["customhudround"].var = indexof(CUSTOMHUD_ROUNDS, mode or "none", 1)
	if step == 1 then
		setinput("customhudstep", "")
	else
		setinput("customhudstep", numtext(step))
	end
	--the rows show the offsets of the kind the type and convert to string give (see currentmode)
	ED.offsetmode = currentmode()
	filloffsets(offsetsofmode(t.valueoffset, ED.offsetmode))
end

--reads the formatting fields into t (the element, or a tag's settings). textdefault: a fallback that looks like a
--number stays text
local function readformatting(t, textdefault)
	--the offsets, done one after another (see customhud_makeoffset for how they're saved)
	t.valueoffset = customhud_makeoffset(readoffsets(t))

	t.mindigits = tonumber(guielements["customhudmindigits"].value)
	t.maxdigits = tonumber(guielements["customhudmaxdigits"].value)

	local d = guielements["customhuddefault"].value
	if d == "" then
		t.default = nil
	elseif tonumber(d) and not textdefault then
		t.default = tonumber(d)
	else
		t.default = d
	end

	local mode = CUSTOMHUD_ROUNDS[guielements["customhudround"].var]
	local step = tonumber(guielements["customhudstep"].value) or 1
	if mode == "none" then
		t.round = nil
	elseif step == 1 then
		if mode == "round" then
			t.round = true
		else
			t.round = mode
		end
	elseif mode == "round" then
		t.round = step
	else
		t.round = {step, mode}
	end
end

--the group fields that are the group's own (shared by every element in it), not the element's
local GROUPFIELDS = {"customhudshape", "customhudradius", "customhudgroupanchor", "customhudheadinganchor", "customhudheading", "customhudpadw", "customhudpadh", "customhudgroupanimated"}

--puts the settings of the group called name into the group fields (empty for no name, or a group without any)
local function fillgroup(name)
	local g = {}
	if name and name ~= "" and type(customhud.groups[name]) == "table" then
		g = customhud.groups[name]
	end
	if g.heading ~= nil then
		setinput("customhudheading", tostring(g.heading))
	else
		setinput("customhudheading", "")
	end
	guielements["customhudshape"].var = indexof(CUSTOMHUD_SHAPES, tostring(g.shape or "none"):lower(), 1)
	if tonumber(g.radius) then
		setinput("customhudradius", numtext(tonumber(g.radius)))
	else
		setinput("customhudradius", "")
	end
	guielements["customhudgroupanchor"].var = indexof(CUSTOMHUD_GROUPANCHORS, tostring(g.anchor or "left"):lower(), 1)
	guielements["customhudheadinganchor"].var = indexof(CUSTOMHUD_HEADINGANCHORS, groupheadinganchor(g), 1)
	local padw, padh = grouppadding(g)
	if g.padding == nil then
		setinput("customhudpadw", "")
		setinput("customhudpadh", "")
	else
		setinput("customhudpadw", numtext(padw))
		setinput("customhudpadh", numtext(padh))
	end
	guielements["customhudgroupanimated"].var = customhud_groupanimated(g)
end

--reads the group fields into the group called name. A group with nothing set is taken out of the groups (its colour,
--which the fields don't show, counts too)
local function readgroup(name)
	if not name or name == "" then
		return
	end
	local g = customhud.groups[name]
	if type(g) ~= "table" then
		g = {}
	end
	local heading = guielements["customhudheading"].value
	if heading == "" then
		g.heading = nil
	else
		g.heading = heading
	end
	local shape = CUSTOMHUD_SHAPES[guielements["customhudshape"].var]
	if shape == "none" then
		g.shape = nil
	else
		g.shape = shape
	end
	--the corner radius: empty is the default (CUSTOMHUD_GROUPRADIUS), and a half-typed one ("-", ".") keeps the last
	local radiustext = guielements["customhudradius"].value
	if not radiustext:match("%S") then
		g.radius = nil
	elseif tonumber(radiustext) then
		g.radius = math.max(0, tonumber(radiustext))
	end
	local anchor = CUSTOMHUD_GROUPANCHORS[guielements["customhudgroupanchor"].var]
	if anchor == "left" then
		g.anchor = nil
	else
		g.anchor = anchor
	end
	local headinganchor = CUSTOMHUD_HEADINGANCHORS[guielements["customhudheadinganchor"].var]
	if headinganchor == "left" then
		g.headinganchor = nil
	else
		g.headinganchor = headinganchor
	end
	local padw = tonumber(guielements["customhudpadw"].value)
	local padh = tonumber(guielements["customhudpadh"].value)
	if (padw and padw ~= 0) or (padh and padh ~= 0) then
		g.padding = {padw or 0, padh or 0}
	else
		g.padding = nil
	end
	--animated is the default, so only false is written
	if guielements["customhudgroupanimated"].var then
		g.animated = nil
	else
		g.animated = false
	end
	if next(g) then
		customhud.groups[name] = g
	else
		customhud.groups[name] = nil
	end
end

--puts the selected element into the fields
local function fillfields()
	local el = selectedelement()
	if not el then
		for _, name in ipairs(INPUTS) do
			setinput(name, "")
		end
		guielements["customhudtostring"].var = false
		guielements["customhudshape"].var = 1
		guielements["customhudgroupanchor"].var = 1
		guielements["customhudheadinganchor"].var = 1
		guielements["customhudgroupanimated"].var = true
		ED.groupname = ""
		ED.editing = nil
		ED.offsetmode = currentmode()
		filloffsets({})
		COND.fillconditions(nil)
		fillcolour(nil)
		return
	end
	setinput("customhudname", elementname(el) or "")
	setinput("customhudvalue", valuetext(el))
	local vt = "auto"
	if el.valuetype then
		vt = tostring(el.valuetype):lower()
	end
	guielements["customhudtype"].var = indexof(CUSTOMHUD_TYPES, vt, 1)
	guielements["customhudalign"].var = indexof(CUSTOMHUD_ALIGNS, el.align, 1)
	local x, y = 0, 0
	if type(el.position) == "table" then
		x, y = tonumber(el.position[1]) or 0, tonumber(el.position[2]) or 0
	end
	setinput("customhudx", numtext(x))
	setinput("customhudy", numtext(y))
	guielements["customhudlocal"].var = (el.localasset == true)
	guielements["customhudtostring"].var = (el.tostring == true)
	if el.group ~= nil then
		setinput("customhudgroup", tostring(el.group))
	else
		setinput("customhudgroup", "")
	end
	ED.groupname = el.group and tostring(el.group) or ""
	fillgroup(ED.groupname)
	fillformatting(edittarget(el))
	COND.fillconditions(el)
	fillcolour(el) --(after the offsets, so a concat row's colour is there)
end

--the value field as a value. A whole tag, "<var=key>" or "<animnumber=name>", is a variable, kept whole (spaces around it
--taken off). Anything else is a text of its own, kept exactly as it's typed: "chocolate", "marioscore" and
--"mariolives[1]" are all just text. (Variables go in as tags: picking a suggestion puts one in)
parsevalue = function(s, vt)
	if vt == "image" then
		return s
	end
	local trimmed = s:match("^%s*(.-)%s*$")
	if customhud_animnumbername(trimmed) or customhud_varkey(trimmed) ~= nil then
		return trimmed --(a tag: kept whole, whatever's in it)
	end
	return s
end

--reads the fields back into the selected element
local function readfields()
	local el = selectedelement()
	if not el then
		return
	end
	--the name: an empty field (or only spaces) is no name
	local name = guielements["customhudname"].value
	if name:match("%S") then
		el.name = name
	else
		el.name = nil
	end

	local vt = CUSTOMHUD_TYPES[guielements["customhudtype"].var]
	if vt == "auto" then
		el.valuetype = nil
	elseif tostring(el.valuetype):lower() ~= vt then
		el.valuetype = vt
	end
	--(a field that still shows the element's value as it was filled in keeps it as it is: a key written as a list in
	--the file, ["mariolives", 1], shows as <var=mariolives[1]> and stays a list until it's changed)
	local typed = guielements["customhudvalue"].value
	if typed ~= valuetext(el) then
		local value = parsevalue(typed, vt)
		if value == "" then
			value = nil --(an empty field is no value)
		end
		el.value = value
	end

	if guielements["customhudtostring"].var then
		el.tostring = true
	else
		el.tostring = nil
	end

	local align = CUSTOMHUD_ALIGNS[guielements["customhudalign"].var]
	if align == "left" then
		el.align = nil
	else
		el.align = align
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

	if guielements["customhudlocal"].var then
		el.localasset = true
	else
		el.localasset = nil
	end

	--the if rows (the element's own, so they're left alone while a tag is being edited)
	if not ED.editing then
		el["if"] = COND.readconditions()
	end

	--the group: the group fields go into the group the element was in when they were filled (ED.groupname). If the
	--name has changed since, editorupdate fills them again from the group it's in now
	local group = guielements["customhudgroup"].value
	if group == "" then
		el.group = nil
	else
		el.group = group
	end
	readgroup(ED.groupname)

	if ED.editing then
		--the formatting fields are the tag's: kept in el.tags while it has any, and taken out once it has none
		local t = customhud_tagsettings(el, ED.editing) or {}
		readformatting(t, false)
		local any = false
		for _, k in ipairs(CUSTOMHUD_TAGFIELDS) do
			if t[k] ~= nil then
				any = true
			end
		end
		if any then
			if type(el.tags) ~= "table" then
				el.tags = {}
			end
			el.tags[ED.editing] = t
		elseif type(el.tags) == "table" then
			el.tags[ED.editing] = nil
			if next(el.tags) == nil then
				el.tags = nil
			end
		end
	else
		local et = editortype()
		readformatting(el, et == "string" or et == "image" or et == "table")
	end
end

--the edit dropdown's entries: "element", then every tag of the element (see customhud_tagsin)
local function editinglist(el)
	local list = {false}
	if el then
		for _, canon in ipairs(customhud_tagsin(el)) do
			list[#list+1] = canon
		end
	end
	return list
end

--keeps the edit dropdown's entries up to date with the element's tags, and switches the fields over when another
--entry is picked. readfields has already put the fields into what they were editing
local function updateediting(el)
	local d = guielements["customhudediting"]
	local list = editinglist(el)
	local key = {}
	for i = 2, #list do
		key[#key+1] = list[i]
	end
	key = table.concat(key, "\n")
	--a tag that's gone from the texts (and has no settings left) can't be edited any more
	if ED.editing then
		local found = false
		for i = 2, #list do
			if list[i] == ED.editing then
				found = true
			end
		end
		if not found then
			ED.editing = nil
			fillfields()
			ED.justfilled = true
		end
	end
	if key ~= ED.editingkey then
		ED.editingkey = key
		ED.editinglist = list
		local entries = {TEXT["element"] or "element"}
		for i = 2, #list do
			entries[i] = list[i]
		end
		local var = 1
		for i = 2, #list do
			if list[i] == ED.editing then
				var = i
			end
		end
		d:setentries(entries, var)
		d.var = var
	end
	local picked = ED.editinglist and ED.editinglist[d.var] or false
	if (picked or nil) ~= ED.editing then
		ED.editing = picked or nil
		fillfields()
		ED.justfilled = true
	end
end

------------------------------------------------------------
-- course maker: the colour fields
------------------------------------------------------------

--the parts of an element the colour fields can colour, as {id, label}: the element itself (all of it), its picture
--(images), each concat row with something in it ("concat:<row>"), and each of its tags
local function colourtargets(el)
	local list = {{"element", TEXT["element"] or "element"}}
	if not el then
		return list
	end
	if editortype() == "image" then
		list[#list+1] = {"picture", TEXT["picture"] or "picture"}
	end
	if ED.offsetmode == "concat" then
		for i = 1, ED.offsetrows do
			local c = concatnames(i)
			if guielements[c] and guielements[c].value ~= "" then
				list[#list+1] = {"concat:" .. i, (TEXT["concat"] or "concat") .. " " .. i}
			end
		end
	end
	for _, canon in ipairs(customhud_tagsin(el)) do
		list[#list+1] = {canon, canon}
	end
	return list
end

local function concatindex(target)
	return tonumber(tostring(target):match("^concat:(%d+)$"))
end

--the colour setting of one part of the element (see colourtargets)
local function getcolourspec(el, target)
	if target == "element" then
		return el.color
	elseif target == "picture" then
		return el.imagecolor
	end
	local i = concatindex(target)
	if i then
		return ED.concatcolours[i] --(readoffsets puts it into the row's concat)
	end
	local set = customhud_tagsettings(el, target)
	return set and set.color
end

--sets the colour of one part of the element. A tag gets settings for it, and a tag left with no settings is taken out
local function setcolourspec(el, target, spec)
	if target == "element" then
		el.color = spec
		return
	elseif target == "picture" then
		el.imagecolor = spec
		return
	end
	local i = concatindex(target)
	if i then
		ED.concatcolours[i] = spec
		return
	end
	local set = customhud_tagsettings(el, target)
	if spec ~= nil then
		if not set then
			if type(el.tags) ~= "table" then
				el.tags = {}
			end
			set = {}
			el.tags[target] = set
		end
		set.color = spec
	elseif set then
		set.color = nil
		if next(set) == nil then
			el.tags[target] = nil
			if next(el.tags) == nil then
				el.tags = nil
			end
		end
	end
end

--everything the colour fields hold right now, as one text, so a change can be told apart from what they were filled with
local function colourstate()
	local parts = {tostring(guielements["customhudcolourvar"].var == true)}
	for _, name in ipairs(COLOURINPUTS) do
		parts[#parts+1] = guielements[name].value
	end
	parts[#parts+1] = guielements["customhudcolvar"].value
	return table.concat(parts, "\n")
end

--a variable colour as its entry shows it: a tag as it is, and a key written as a list as its <var=...> tag
local function colourvartext(spec)
	if type(spec) == "table" then
		return "<var=" .. customhud_keytext(spec) .. ">"
	end
	return tostring(spec)
end

fillcolour = function(el)
	local spec = el and getcolourspec(el, ED.colourof)
	local var = customhud_colourisvariable(spec)
	guielements["customhudcolourvar"].var = var
	if var then
		setinput("customhudcolvar", colourvartext(spec))
		for _, name in ipairs(COLOURINPUTS) do
			setinput(name, "")
		end
	else
		setinput("customhudcolvar", "")
		for i, name in ipairs(COLOURINPUTS) do
			local n = type(spec) == "table" and tonumber(spec[i])
			setinput(name, n and numtext(n) or "")
		end
	end
	ED.colourshown = colourstate()
end

--reads the colour fields into the part they're for, once they've changed since they were filled (so a colour that's
--only looked at stays the way the file has it: [r, g, b] isn't rewritten as [r, g, b, 255])
local function readcolour(el)
	local state = colourstate()
	if state == ED.colourshown then
		return
	end
	ED.colourshown = state
	local spec = nil
	if guielements["customhudcolourvar"].var then
		--a variable: kept as a <var=...> tag. A key typed without one gets one
		local text = guielements["customhudcolvar"].value:match("^%s*(.-)%s*$")
		if text ~= "" then
			if text:find("[<>]") then
				spec = text
			else
				spec = "<var=" .. text .. ">"
			end
		end
	else
		--its own numbers: a field left empty is 255, and with all four empty there's no colour
		local c, any = {}, false
		for i, name in ipairs(COLOURINPUTS) do
			local n = tonumber(guielements[name].value)
			if n and n == n then
				c[i] = math.max(0, math.min(255, n))
				any = true
			else
				c[i] = 255
			end
		end
		if any then
			spec = c
		end
	end
	setcolourspec(el, ED.colourof, spec)
end

--keeps the colour dropdown's entries up to date with the element's parts, fills the colour fields when another part is
--picked (or the one they were for is gone), and otherwise reads them into it
local function updatecolour(el)
	local d = guielements["customhudcolourof"]
	local list = colourtargets(el)
	local found = false
	for _, t in ipairs(list) do
		if t[1] == ED.colourof then
			found = true
		end
	end
	if not found then
		ED.colourof = "element"
		ED.colourkey = nil
		fillcolour(el)
	end
	local keyparts = {}
	for i, t in ipairs(list) do
		keyparts[i] = t[1] .. "\t" .. t[2]
	end
	local key = table.concat(keyparts, "\n")
	if key ~= ED.colourkey then
		ED.colourkey = key
		ED.colourlist = list
		local entries, var = {}, 1
		for i, t in ipairs(list) do
			entries[i] = t[2]
			if t[1] == ED.colourof then
				var = i
			end
		end
		d:setentries(entries, var)
		d.var = var
	end
	local picked = ED.colourlist[d.var] and ED.colourlist[d.var][1] or "element"
	if picked ~= ED.colourof then
		ED.colourof = picked
		fillcolour(el)
		return
	end
	readcolour(el)
end

function customhud_togglecolourvar(var)
	guielements["customhudcolourvar"].var = (var == true)
end

--the group's animated checkbox (readgroup writes it into the group)
function customhud_togglegroupanimated(var)
	guielements["customhudgroupanimated"].var = (var == true)
end

local function selectindex(i)
	ED.editing = nil
	ED.editingkey = nil
	ED.colourof = "element" --(another element's colour fields start on the element)
	ED.colourkey = nil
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

--a copy of a value, with every table in it copied too, and without fields starting with _ (like the preview's _bounds)
local function deepcopy(v)
	if type(v) ~= "table" then
		return v
	end
	local t = {}
	for k, w in pairs(v) do
		if not (type(k) == "string" and k:sub(1, 1) == "_") then
			t[k] = deepcopy(w)
		end
	end
	return t
end

--the + button. Holding Ctrl while an element is selected duplicates it instead: the copy has everything the element
--has (its offsets, tags and group included), goes right after it, and is selected
function customhud_addelement()
	local ctrl = love.keyboard.isDown("lctrl") or love.keyboard.isDown("rctrl")
	local source = selectedelement()
	if ctrl and source then
		readfields() --(the element as the fields have it right now)
		local copy = deepcopy(source)
		local insertat = ED.selected+1
		table.insert(customhud.elements, insertat, copy)
		ED.dirty = true
		selectindex(insertat)
		local copied = elementname(source)
		if copied then
			notice.new("Duplicated element " .. (insertat-1) .. " (" .. copied .. ")", nil, 2)
		else
			notice.new("Duplicated element " .. (insertat-1), nil, 2)
		end
		return
	end
	--a new element starts empty: no value, no offset, auto type, left, at (0, 0), no digits,
	--no fallback and no rounding
	local el = {position = {0, 0}}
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

function customhud_togglelocal(var)
	guielements["customhudlocal"].var = (var == true)
end

function customhud_openfolder()
	if not love.filesystem.getInfo(customhud_folder(), "directory") then
		love.filesystem.createDirectory(customhud_folder())
	end
	openfile(customhud_folder())
end

--the tab's refresh data button: fades to black and shows an overlay, like the other refresh data buttons
function customhud_refresh()
	renderoverlay("refreshing custom hud data...")
	local keep = ED.selected
	customhud_load(true)
	ED.dirty = false
	selectindex(keep)
	notice.new("Refreshed custom hud data", nil, 2)
end

--the helpers for the tab's two modes, in one local table (see COND: the file is close to the 200 locals LuaJIT allows)
local MODE = {}

--how wide a button is drawn, in game pixels (gui.lua draws it 3+width+space*2 wide)
function MODE.buttonwidth(b)
	return 3 + b.width + (b.space or 0)*2
end

--puts a GUI element at x, y, and keeps its basex and basey there too
function MODE.placeat(e, x, y)
	e.x, e.basex, e.y, e.basey = x, x, y, y
end

--the hint under the preview, on one line
function MODE.previewhint()
	return (TEXT["click to move it,\ndrop .png to add"] or "click to move it,\ndrop .png to add"):gsub("%s*\n%s*", " ")
end

--works out where the preview goes in preview mode: the whole screen, as big as fits in the editor's frame, under hide
--default hud and above the hint, and centred across the frame
function customhud_previewgeometry()
	local top = ED.frametop + 17 --(under the hide default hud checkbox)
	local bottom = ED.framebottom - 8 - 3 --(above the hint, which is one line)
	local fw = ED.frameright - ED.frameleft
	local sw, sh = width*16, height*16
	ED.ps = math.max(0.01, math.min(fw/sw, (bottom-top)/sh))
	ED.pw = sw*ED.ps
	ED.ph = sh*ED.ps
	ED.px = ED.frameleft + (fw - ED.pw)/2
	ED.py = top
end

--puts the bottom bar's controls (and hide default hud) where the current mode has them, and switches on the ones that
--show. Creator mode: save hud and local asset on the bottom bar. Preview mode: open folder and refresh data on the
--bottom bar instead, and hide default hud at the top of the frame, above the preview. The mode toggle is always at the
--bottom right of the frame
function customhud_applypreviewlayout()
	--the scrollbars always go with the editor's frame (they only show in creator mode). Their handles are worked out
	--again next time, so a handle never keeps a size from before
	if guielements["customhudscroll"] then
		MODE.placeat(guielements["customhudscroll"], ED.barx, guielements["customhudscroll"].y)
	end
	if guielements["customhudhscroll"] then
		MODE.placeat(guielements["customhudhscroll"], ED.hbarx, ED.hbary)
	end
	ED.barrange, ED.hbarrange = nil, nil

	local save = guielements["customhudsave"]
	local localcb = guielements["customhudlocal"]
	local replace = guielements["customhudreplace"]
	local openf = guielements["customhudopenfolder"]
	local refresh = guielements["customhudrefresh"]
	local toggle = guielements["customhudtogglepreview"]
	if not (save and localcb and replace and openf and refresh and toggle) then
		return
	end
	local bary = ED.barbottomy

	--the toggle first, so the rest can keep clear of it. Its width follows its label
	toggle.text = ED.previewmode and (TEXT["edit hud"] or "edit hud") or (TEXT["preview hud"] or "preview hud")
	toggle.width = utf8.len(toggle.text)*8
	MODE.placeat(toggle, math.max(ED.frameleft, ED.frameright - MODE.buttonwidth(toggle)), bary)
	toggle.active = true

	if ED.previewmode then
		save.active = false
		localcb.active = false
		openf.active = true
		refresh.active = true
		replace.active = true
		MODE.placeat(openf, ED.frameleft, bary)
		local refreshx = ED.frameleft + MODE.buttonwidth(openf) + 8
		if refreshx + MODE.buttonwidth(refresh) + 14 > toggle.x then --(room for the unsaved changes mark, too)
			--(a long translation: refresh data goes up to the top right of the frame instead, across from hide default
			--hud, so nothing on the bottom bar runs into the toggle)
			MODE.placeat(refresh, ED.frameright - MODE.buttonwidth(refresh), ED.frametop)
		else
			MODE.placeat(refresh, refreshx, bary)
		end
		MODE.placeat(replace, ED.frameleft, ED.frametop + 3)
		customhud_previewgeometry()
	else
		save.active = true
		localcb.active = selectedelement() ~= nil and not ED.editing
		replace.active = false
		openf.active = false
		refresh.active = false
		MODE.placeat(save, ED.frameleft, bary)
		MODE.placeat(localcb, save.x + save.width + 7 + 16, bary + 3)
	end
end

--the preview hud / edit hud button: switches between creator mode and preview mode
function customhud_togglepreview()
	ED.previewmode = not ED.previewmode
	ED.dragging = false
	ED.ac.open = false --(the value field's suggestions, see the autocomplete further down)
	customhud_applypreviewlayout()
	--(editoractivate switches the editor's fields off for preview mode, and back on for creator mode)
	if editormode and editormenuopen and editorstate == "custom" and customtabstate == "text" and textstate == "customhud" then
		customhud_editoractivate()
	end
end

--builds the fields. editor_load runs it after the other text tabs' elements
function customhud_editorload()
	if customhud.loadedfor ~= customhud_mappackpath() then
		customhud_load()
	end

	--labels go in the left column, the fields after the longest one
	local labelkeys = {"name", "edit", "value","offset", "type", "group", "shape", "radius", "anchor", "heading", "padding", "pos", "if", "color", "rgba", "digits", "fallback", "round"}
	local longest = 0
	for _, k in ipairs(labelkeys) do
		longest = math.max(longest, utf8.len(TEXT[k] or k))
	end
	local cx = 10 + longest*8 + 6
	--an if row's and/or dropdown sits where the labels go, so the fields start after it too
	local joinw = 1
	for _, s in ipairs(COND.conditionjoinlabels()) do
		joinw = math.max(joinw, utf8.len(s))
	end
	ED.ifjoinw = joinw
	cx = math.max(cx, 10 + 13 + joinw*8 + 4)
	ED.cx = cx
	local right = ED.right --the fields end here, then the column's scrollbar, at the right of the editor's frame

	--element picker: dropdown, then +, x, up and down (they don't scroll), across the top of the editor's frame
	local bx = ED.frameright-13*4-3
	guielements["customhudelement"] = guielement:new("dropdown", 10, 58, math.floor((bx-4-10-13)/8), customhud_selectelement, 1, "-")
	guielements["customhudadd"] = guielement:new("button", bx, 57, "+", customhud_addelement, 1)
	guielements["customhudadd"].textcolor = {0, 200, 0}
	guielements["customhudremove"] = guielement:new("button", bx+14, 57, "x", customhud_removeelement, 1)
	guielements["customhudremove"].textcolor = {200, 0, 0}
	guielements["customhudup"] = guielement:new("button", bx+28, 57, "↑", customhud_moveelement, 1, {-1})
	guielements["customhuddown"] = guielement:new("button", bx+42, 57, "↓", customhud_moveelement, 1, {1})

	--everything under the picker scrolls (layout and placeall put it in place)
	guielements["customhudname"] = COND.input(cx, 0, math.max(4, math.min(16, math.floor((right-cx-5)/8))), nil, "", 30)
	guielements["customhudediting"] = guielement:new("dropdown", cx, 0, math.max(4, math.floor((right-cx-5-13)/8)), dropdownfunc("customhudediting"), 1, TEXT["element"] or "element")
	ED.editing, ED.editingkey = nil, nil
	ED.detectedshown = nil --(the type dropdown is new: it shows auto until something is detected)
	guielements["customhudvalue"] = COND.input(cx, 0, math.max(4, math.floor((right-cx-5)/8)), nil, "", 100)
	--the offsets (numbers only, see customhud_offsetavailable): one row each, how, then the amount for the ways that
	--use one, then x to take the row out. + under them adds one
	ED.offsetamountw = math.max(2, math.floor((right - (cx+82) - 5 - 3 - 13 - 28)/8))
	ED.numberxx = cx+82 + ED.offsetamountw*8+5 + 3 --where a number row's x goes
	ED.numberupx = ED.numberxx + 14
	ED.numberdownx = ED.numberxx + 28
	--a concat row: the entry, then its start/end/both dropdown (5 characters wide), then the x, up and down
	ED.concatw = math.max(4, math.floor((right-cx-5)/8)) --as wide as the value field: the column scrolls sideways for the rest
	ED.concatatx = cx + ED.concatw*8+5 + 4
	ED.concatxx = ED.concatatx + 53 + 3
	ED.concatupx = ED.concatxx + 14
	ED.concatdownx = ED.concatxx + 28
	--convert to string, under the value: the value is turned into its text, and the offsets concat
	--(it sits at the left edge, under the labels, so its own label has room before the fields are cut off at barx. A
	--language file without the "stringify" key still shows it in english)
	guielements["customhudtostring"] = guielement:new("checkbox", 10, 0, customhud_toggletostring, false, TEXT["stringify"] or "convert to string")
	for i = 1, ED.offsetrows or 0 do --(rows from an earlier editor load)
		for _, name in ipairs(rownames(i)) do
			guielements[name] = nil
		end
	end
	ED.offsetrows = 0
	guielements["customhudoffsetadd"] = guielement:new("button", cx, 0, "+", customhud_addoffset, 1)
	guielements["customhudoffsetadd"].textcolor = {0, 200, 0}
	guielements["customhudtype"] = guielement:new("dropdown", cx, 0, 6, dropdownfunc("customhudtype"), 1, unpack(CUSTOMHUD_TYPES))
	guielements["customhudalign"] = guielement:new("dropdown", cx+67, 0, 6, dropdownfunc("customhudalign"), 1, unpack(CUSTOMHUD_ALIGNS))
	local fieldwidth = math.max(4, math.min(16, math.floor((right-cx-5)/8)))
	guielements["customhudx"] = COND.input(cx, 0, 5, nil, "", 8)
	guielements["customhudy"] = COND.input(cx+58, 0, 5, nil, "", 8)
	--the if rows: [value][operator][compare][x]. The operator dropdown is as wide as its longest entry (exists and not
	--exists, in the open language): the column scrolls sideways for the rest, like a concat row
	local opw = 2
	for _, s in ipairs(COND.conditionoplabels()) do
		opw = math.max(opw, utf8.len(s))
	end
	--value and compare are as wide as the main value input; the column scrolls sideways for the rest
	local valuew = math.max(4, math.floor((right-cx-5)/8))
	ED.ifvaluew, ED.ifopw, ED.ifcmpw = valuew, opw, valuew
	--[open][value][op][compare][close][x][up][down]
	ED.ifopenx = cx
	ED.ifvaluex = cx + 13 + 4 --after the "(" button
	ED.ifopx = ED.ifvaluex + ED.ifvaluew*8+5 + 4
	ED.ifcmpx = ED.ifopx + ED.ifopw*8+13 + 4
	ED.ifclosex = ED.ifcmpx + ED.ifcmpw*8+5 + 4
	ED.ifxx = ED.ifclosex + 13 + 3
	ED.ifupx = ED.ifxx + 14
	ED.ifdownx = ED.ifxx + 28
	for i = 1, ED.ifrows or 0 do --(rows from an earlier editor load)
		for _, name in ipairs(COND.ifrownames(i)) do
			guielements[name] = nil
		end
	end
	ED.ifrows = 0
	guielements["customhudifand"] = guielement:new("button", cx, 0, "+ " .. (TEXT["and"] or "and"), customhud_addcondition, 1, {"and"})
	guielements["customhudifand"].textcolor = {0, 200, 0}
	local andbutton = guielements["customhudifand"]
	guielements["customhudifor"] = guielement:new("button", cx + andbutton.width + 8, 0, "+ " .. (TEXT["or"] or "or"), customhud_addcondition, 1, {"or"})
	guielements["customhudifor"].textcolor = {0, 200, 0}
	--the colour: which part of the element it's for, variable colour (at the left edge, like convert to string), then
	--red, green, blue and alpha, or the variable in their place
	guielements["customhudcolourof"] = guielement:new("dropdown", cx, 0, math.max(4, math.floor((right-cx-5-13)/8)), dropdownfunc("customhudcolourof"), 1, TEXT["element"] or "element")
	guielements["customhudcolourvar"] = guielement:new("checkbox", 10, 0, customhud_togglecolourvar, false, TEXT["variable color"] or "variable color")
	for i, name in ipairs(COLOURINPUTS) do
		guielements[name] = COND.input(cx + (i-1)*33, 0, 3, nil, "", 3)
	end
	guielements["customhudcolvar"] = COND.input(cx, 0, math.max(4, math.floor((right-cx-5)/8)), nil, "", 100)
	ED.colourright = cx + 3*33 + 29 --(where the alpha field ends)
	ED.colourof, ED.colourkey, ED.concatcolours = "element", nil, {}
	guielements["customhudmindigits"] = COND.input(cx, 0, 3, nil, "", 3)
	guielements["customhudmaxdigits"] = COND.input(cx+42, 0, 3, nil, "", 3)
	--the group (with autocomplete for every group name there is), and the group's shape, anchor, heading and padding
	guielements["customhudgroup"] = COND.input(cx, 0, fieldwidth, nil, "", 30)
	guielements["customhudshape"] = guielement:new("dropdown", cx, 0, 9, dropdownfunc("customhudshape"), 1, unpack(CUSTOMHUD_SHAPES))
	guielements["customhudgroupanchor"] = guielement:new("dropdown", cx, 0, 6, dropdownfunc("customhudgroupanchor"), 1, unpack(CUSTOMHUD_GROUPANCHORS))
	guielements["customhudradius"] = COND.input(cx, 0, 3, nil, "", 4)
	--the heading row: where the heading sits (left, center or right), then its text in the rest of the row
	guielements["customhudheadinganchor"] = guielement:new("dropdown", cx, 0, 6, dropdownfunc("customhudheadinganchor"), 1, unpack(CUSTOMHUD_HEADINGANCHORS))
	local headingwidth = math.max(4, math.min(16, math.floor((right-(cx+67)-5)/8)))
	guielements["customhudheading"] = COND.input(cx+67, 0, headingwidth, nil, "", 60)
	guielements["customhudpadw"] = COND.input(cx, 0, 3, nil, "", 4)
	guielements["customhudpadh"] = COND.input(cx+42, 0, 3, nil, "", 4)
	--whether the group's shape eases and fades (ticked, the default) or goes straight to its new size
	guielements["customhudgroupanimated"] = guielement:new("checkbox", 10, 0, customhud_togglegroupanimated, true, TEXT["animated shape"] or "animated shape")
	guielements["customhuddefault"] = COND.input(cx, 0, fieldwidth, nil, "", 30)
	guielements["customhudround"] = guielement:new("dropdown", cx, 0, 5, dropdownfunc("customhudround"), 1, unpack(CUSTOMHUD_ROUNDS))
	guielements["customhudround"].dropup = true --(near the bottom of the column: its list opens upwards)
	guielements["customhudstep"] = COND.input(cx+68, 0, 4, nil, "", 6)
	setoffsetrows(1)
	COND.setconditionrows(1)

	--the column's scrollbar. The mouse wheel over the column scrolls it (see customhud_editormousepressed), so the
	--scrollbar doesn't take the wheel itself
	guielements["customhudscroll"] = guielement:new("scrollbar", ED.barx, ED.viewtop, 40, 8, 30, 0, "ver")
	guielements["customhudscroll"].scrollstepdisabled = true
	--and the sideways one, along the bottom (shift and the wheel scroll it)
	guielements["customhudhscroll"] = guielement:new("scrollbar", ED.hbarx, ED.hbary, ED.hbarright-ED.hbarx, 30, 6, 0, "hor")
	guielements["customhudhscroll"].scrollstepdisabled = true
	guielements["customhudhscroll"].typeable = false --(a plain scrollbar, not a slider you can type a number into)
	ED.scroll, ED.hscroll = 0, 0
	ED.barrange, ED.hbarrange = nil, nil
	updatetabbar()
	placeall()

	--bottom controls (positions and which ones show are set by customhud_applypreviewlayout)
	guielements["customhudsave"] = guielement:new("button", 10, 201, TEXT["save hud"], customhud_save, 2)
	guielements["customhudsave"].bordercolor = {255, 0, 0}
	guielements["customhudsave"].bordercolorhigh = {255, 127, 127}
	local save = guielements["customhudsave"]
	--local asset is next to save hud in creator mode
	guielements["customhudlocal"] = guielement:new("checkbox", save.x+save.width+7+16, 204, customhud_togglelocal, false, TEXT["local asset"])
	--preview mode: hide default hud above the preview, and open folder and refresh data where save hud and local asset go
	guielements["customhudreplace"] = guielement:new("checkbox", 10, 60, customhud_setreplacedefault, customhud.replacedefault, TEXT["hide default hud"])
	guielements["customhudopenfolder"] = guielement:new("button", 10, 201, TEXT["open folder"], customhud_openfolder, 1)
	guielements["customhudrefresh"] = guielement:new("button", 100, 201, TEXT["refresh data"], customhud_refresh, 1)
	--preview hud / edit hud: always at the bottom right of the editor's frame
	guielements["customhudtogglepreview"] = guielement:new("button", 300, 201, TEXT["preview hud"] or "preview hud", customhud_togglepreview, 1)

	for name in pairs(guielements) do
		if name:sub(1, 9) == "customhud" and name ~= "customhudtexttab" then
			guielements[name].active = false
		end
	end

	--the tab starts in creator mode, with the editor in the whole frame
	ED.previewmode = false
	customhud_applypreviewlayout()
	customhud_previewgeometry()
	ED.dragging = false
	ED.selected = math.min(math.max(ED.selected, 1), #customhud.elements)
	ED.labels = ""
	refreshlabels()
	fillfields()
	ED.justfilled = true
end

--whether the offset field can be used: always, now every type has offsets. The string and image types' offsets concat
function customhud_offsetavailable()
	return true
end

--whether convert to string can be used: not with the string type (its offsets always concat) or image
function customhud_tostringavailable()
	local vt = editortype()
	return vt ~= "string" and vt ~= "image"
end

--whether offset row i's amount field is used (row 1 when i is left out): not with none, reverse, abs or sqrt
function customhud_offsetamountused(i)
	local m = offsetnames(i or 1)
	if not guielements[m] then
		return false
	end
	local method = CUSTOMHUD_OFFSETS[guielements[m].var]
	return method ~= "none" and not customhud_offsetunary(method)
end

--the elements that scroll with the column and are switched on whenever an element is selected
local FIELDS = {"customhudname", "customhudediting", "customhudvalue","customhudtype", "customhudalign", "customhudx", "customhudy",
	"customhudmindigits", "customhudmaxdigits", "customhuddefault", "customhudround", "customhudstep", "customhudcolourof", "customhudcolourvar"}

--switches the offset rows on and off with the type and each row's method (they can change at any time)
local function updateoffsetfields(has)
	local available = has and customhud_offsetavailable()
	local concat = (ED.offsetmode == "concat")
	--each row shows its method and amount, or its concat entry and start/end/both, for the kind it's for
	local function set(name, on)
		if on then
			guielements[name].active = true
		elseif guielements[name].active or guielements[name].inputting or guielements[name].extended then
			switchoff(guielements[name])
		end
	end
	for i = 1, ED.offsetrows do
		local m, a, x, u, d = offsetnames(i)
		local c, at = concatnames(i)
		set(m, available and not concat)
		set(a, available and not concat and customhud_offsetamountused(i))
		set(c, available and concat)
		set(at, available and concat)
		guielements[x].active = available
		set(u, available and i > 1)
		set(d, available and i < ED.offsetrows)
		if concat then
			guielements[x].basex = ED.concatxx
			guielements[u].basex = ED.concatupx
			guielements[d].basex = ED.concatdownx
		else
			guielements[x].basex = ED.numberxx
			guielements[u].basex = ED.numberupx
			guielements[d].basex = ED.numberdownx
		end
	end
	guielements["customhudoffsetadd"].active = available
	set("customhudtostring", has and customhud_tostringavailable() and not ED.editing)
	--while a tag is being edited, only the formatting fields are its: the element's own are greyed out
	for _, name in ipairs(ELEMENTONLY) do
		if name ~= "customhudtostring" then
			--local asset is only in creator mode (preview off); preview mode swaps it for open folder / refresh data
			if name == "customhudlocal" then
				set(name, has and not ED.editing and not ED.previewmode)
			else
				set(name, has and not ED.editing)
			end
		end
	end
	--the group's settings need a group to go into
	local grouped = has and not ED.editing and guielements["customhudgroup"].value ~= ""
	for _, name in ipairs(GROUPFIELDS) do
		set(name, grouped)
	end
	--the corner radius is only for the rounded shape
	set("customhudradius", grouped and CUSTOMHUD_SHAPES[guielements["customhudshape"].var] == "rounded")
	--the colour: its four numbers, or the variable while variable colour is ticked
	local variable = guielements["customhudcolourvar"].var == true
	set("customhudcolourof", has)
	set("customhudcolourvar", has)
	for _, name in ipairs(COLOURINPUTS) do
		set(name, has and not variable)
	end
	set("customhudcolvar", has and variable)
	COND.updateconditionfields(has)
end

--texttabtab runs this when the custom hud tab opens (everything else was switched off before it)
function customhud_editoractivate()
	local has = (ED.selected > 0 and selectedelement() ~= nil)
	guielements["customhudreplace"].var = customhud.replacedefault
	guielements["savecustomtext"].active = false
	--save / local asset vs open folder / refresh data / hide default, and the column width
	customhud_applypreviewlayout()
	if ED.previewmode then
		--preview mode: hide the whole element editor; only the preview and bottom controls stay
		local editorbits = {
			"customhudelement", "customhudadd", "customhudremove", "customhudup", "customhuddown",
			"customhudscroll", "customhudhscroll", "customhudoffsetadd", "customhudifand", "customhudifor",
		}
		for _, name in ipairs(editorbits) do
			if guielements[name] then
				switchoff(guielements[name])
			end
		end
		for _, name in ipairs(FIELDS) do
			if guielements[name] then
				switchoff(guielements[name])
			end
		end
		updateoffsetfields(false)
		COND.updateconditionfields(false)
		return
	end
	guielements["customhudelement"].active = has
	guielements["customhudadd"].active = true
	guielements["customhudremove"].active = has
	guielements["customhudup"].active = has and ED.selected > 1
	guielements["customhuddown"].active = has and ED.selected < #customhud.elements
	for _, name in ipairs(FIELDS) do
		guielements[name].active = has
	end
	updateoffsetfields(has)
	updatetabbar()
	guielements["customhudscroll"].active = has and tabscrollrange() > 0
	updatetabhbar()
	guielements["customhudhscroll"].active = has and tabhscrollrange() > 0
	guielements["customhudlocal"].active = has
end

--whether a point (screen pixels) is on the part of the left column that scrolls
local function incolumn(mx, my)
	local x, y = mx/scale, my/scale
	return x >= ED.viewleft and x < ED.barx+8 and y >= ED.viewtop and y < ED.viewbottom
end

--keeps the column scrolled where its scrollbar says, and only lets the mouse reach the scrolled elements on the part of
--the column that shows. An open dropdown's list can go past it, so it's left alone
local function updatecolumn()
	local has = selectedelement() ~= nil
	--the sideways scrollbar first: while it shows, the column ends above it
	updatetabhbar()
	local hbar = guielements["customhudhscroll"]
	hbar.active = has and tabhscrollrange() > 0
	if hbar.active then
		ED.viewbottom = ED.hbarviewbottom
	else
		ED.viewbottom = ED.fullviewbottom
	end
	local bar = guielements["customhudscroll"]
	updatetabbar()
	bar.active = has and tabscrollrange() > 0
	placeall() --(every frame: the x buttons move with the kind of row, and the column can scroll both ways)
	local mx, my = love.mouse.getPosition()
	local inside = incolumn(mx, my)
	for name in pairs(ED.pos) do
		local e = guielements[name]
		if e then
			e.nohover = not inside and not e.extended
		end
	end
end

local function previewtohud(mx, my)
	return (mx/scale - ED.px)/ED.ps, (my/scale - ED.py)/ED.ps
end

local function inpreview(mx, my)
	if not ED.previewmode then
		return false
	end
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
local acrowat, acupdate, acwheel, acbarclick, acmarqueeupdate

--editor_mousepressed runs this first: true when the click was used
function customhud_editormousepressed(x, y, button)
	if not tabopen() then
		return false
	end
	--sideways wheel turns (a touchpad, or a wheel that tilts) scroll the fields sideways while the mouse is over them or
	--their sideways scrollbar. Anywhere in the tab, they're used up here, so they never count as a click on a button or
	--pick an option from an open dropdown
	if (button == "wl" or button == "wr") then
		if editor_gui_interaction_enabled() then
			local hbar = guielements["customhudhscroll"]
			local gy = y/scale
			local overbar = gy >= ED.hbary and gy < ED.hbary+6 and x/scale >= ED.hbarx and x/scale < ED.hbarright
			if hbar and hbar.active and not guielement.getopendropdown() and (incolumn(x, y) or overbar) then
				if button == "wl" then
					hbar:wheelscrollbar("wu") --(left: towards the start)
				else
					hbar:wheelscrollbar("wd")
				end
			end
		end
		ignoregui = true
		return true
	end

	--the mouse wheel scrolls the suggestions while they're open and scroll, wherever the mouse is (the same as an open
	--dropdown's list). Otherwise it scrolls the left column while it's over it
	if (button == "wu" or button == "wd") and editor_gui_interaction_enabled() then
		local dir = 1
		if button == "wu" then
			dir = -1
		end
		if acwheel(x, y, dir) then
			ignoregui = true
			return true
		end
		local bar = guielements["customhudscroll"]
		local hbar = guielements["customhudhscroll"]
		local sideways = love.keyboard.isDown("lshift") or love.keyboard.isDown("rshift")
		if sideways and not (hbar and hbar.active) then
			sideways = false --(nothing to scroll sideways: the wheel scrolls up and down as usual)
		end
		if sideways then
			bar = hbar
		end
		local over = incolumn(x, y) or (sideways and hbar.active and y/scale >= ED.hbary and y/scale < ED.hbary+6 and x/scale >= ED.hbarx and x/scale < ED.hbarright)
		if not guielement.getopendropdown() and bar and bar.active and over then
			bar:wheelscrollbar(button)
			ignoregui = true
			return true
		end
		return false
	end
	--right click on an if-row ( or ) button lowers its grouping count by 1 (no change at 0);
	--Ctrl+right click clears it to 0
	if button == "r" then
		if not editor_gui_interaction_enabled() or guielement.getopendropdown() then
			return false
		end
		local dir = bool2int(love.keyboard.isDown("lctrl") or love.keyboard.isDown("rctrl"))-1
		for i = 1, ED.ifrows or 0 do
			local _, _, _, _, _, _, _, op, cl = COND.ifnames(i)
			for _, name in ipairs({op, cl}) do
				local e = guielements[name]
				if e and e.active and e:inhighlight(x, y) then
					local which = (name == cl) and "close" or "open"
					customhud_togglegroup(i, which, dir)
					ignoregui = true
					return true
				end
			end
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
	if ED.previewmode then
		--preview mode: the editor's fields are hidden and switched off, so nothing here may switch them back on. Only
		--dragging the selected element around the preview is left
		ED.ac.open = false
		if ED.ac.bar then
			ED.ac.bar.active = false
		end
		if ED.dragging then
			if love.mouse.isDown("l") and selectedelement() then
				local mx, my = love.mouse.getPosition()
				moveto(mx, my)
			else
				ED.dragging = false
			end
		end
		return
	end
	updatecolumn()
	acupdate(dt)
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
	local before = customhud_encodeelement(el) .. encodevalue(customhud.groups, "")
	--the colour fields first: a concat row's colour goes into its concat when readfields reads the rows
	updatecolour(el)
	readfields()
	--another group name: the group fields show that group's settings now
	local groupname = el.group and tostring(el.group) or ""
	if groupname ~= ED.groupname then
		ED.groupname = groupname
		fillgroup(groupname)
	end
	updateediting(el)
	--with auto, the type dropdown's header shows the type the value is detected as, in light blue (while its list is
	--closed: the list itself always says auto). Unrecognised, it just says auto
	local td = guielements["customhudtype"]
	local detected = nil
	if td.var == 1 and not td.extended and td:getlistprogress() <= 0 then
		detected = customhud_detecttype(el)
	end
	if detected ~= ED.detectedshown then
		ED.detectedshown = detected
		if detected then
			local display = {}
			for i, t in ipairs(CUSTOMHUD_TYPES) do
				display[i] = t
			end
			display[1] = detected
			td.displayentries = display
			td:setentrycolors({[1] = {127, 200, 255}})
		else
			td.displayentries = nil
			td:setentrycolors(nil)
		end
	end
	--the type or convert to string changed which kind of offsets the rows are for: they show that kind now
	local mode = currentmode()
	if mode ~= ED.offsetmode then
		ED.offsetmode = mode
		filloffsets(offsetsofmode(el.valueoffset, mode))
		ED.barrange = nil
	end
	if ED.justfilled then
		--the first read after filling the fields only tidies the element up (a type in capitals becomes lowercase and so on)
		ED.justfilled = false
		refreshlabels()
	elseif customhud_encodeelement(el) .. encodevalue(customhud.groups, "") ~= before then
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
	ensuremappackdirectory()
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

--keycursor is the suggestion picked with Up and Down (nil while the mouse decides), the same as a dropdown's
ED.ac = {items = {}, keycursor = nil, scroll = 0, dismissed = false, key = false, open = false, hover = nil}
local AC = ED.ac

--Which values each type (CUSTOMHUD_TYPES) can show, for the suggestions. "concat" is a concat row's entry
local function accepts(v, vt)
	local tv = type(v)
	if vt == "number" then
		return tv == "number" or (tv == "string" and tonumber(v) ~= nil)
	elseif vt == "string" then
		return tv == "number" or tv == "string" or tv == "boolean"
	elseif vt == "colour" then
		--a variable colour: a list of 3 or 4 numbers (see customhud_colour)
		if tv ~= "table" then
			return false
		end
		local n = #v
		if n ~= 3 and n ~= 4 then
			return false
		end
		for i = 1, n do
			if type(v[i]) ~= "number" then
				return false
			end
		end
		return true
	elseif vt == "table" or vt == "auto" or vt == "concat" then
		if tv == "table" then
			--a table shows its numbers, text and true or false (see formattable), so it needs one of those
			local n = 0
			for _, w in pairs(v) do
				local tw = type(w)
				if tw == "number" or tw == "string" or tw == "boolean" then
					return true
				end
				n = n + 1
				if n > 64 then
					return false
				end
			end
			return false
		end
		if vt == "auto" then
			return tv == "number" or tv == "string" --(auto doesn't recognise true or false)
		end
		return vt ~= "table" and (tv == "number" or tv == "string" or tv == "boolean")
	end
	return false
end

--whether a value is worth suggesting for a type: the type accepts it, or it's a table with something the type accepts
--in it, a few levels down at most (so mariolives is suggested for numbers, on the way to mariolives[1]). budget is how
--many values it may still look at, so a huge table doesn't hold up the frame
local function offers(v, vt, depth, budget)
	budget[1] = budget[1] - 1
	if budget[1] < 0 then
		return false
	end
	if accepts(v, vt) then
		return true
	end
	if type(v) ~= "table" or depth <= 0 then
		return false
	end
	--empty tables are skipped for free: objects has over 150 lists, most of them empty, and counting those used to stop
	--the search before it reached player or the enemies
	local n = 0
	for _, w in pairs(v) do
		local tw = type(w)
		if tw == "number" or tw == "string" or tw == "boolean" or (tw == "table" and next(w) ~= nil) then
			if offers(w, vt, depth-1, budget) then
				return true
			end
			n = n + 1
			if n > 64 or budget[1] < 0 then
				return false
			end
		end
	end
	return false
end

local OFFERDEPTH = 3 --how many levels into a table it looks for something the type accepts
local OFFERBUDGET = 400 --how many values it looks at for each suggestion, at most

--the names a value can start with, for a type: the hud keys, then every variable in the game whose value the type
--accepts, or that leads to one. Classes and libraries (tables with a metatable) never count at the root.
--Worked out again at most once a second for each type
local rootcache = {}
local function rootnames(vt)
	local now = love.timer.getTime()
	local cached = rootcache[vt]
	if cached and now - cached.time < 1 then
		return cached.names
	end
	local names = {}
	for k, f in pairs(COMPUTED) do
		local ok, v = pcall(f)
		if ok and offers(v, vt, 0, {OFFERBUDGET}) then
			names[#names+1] = k
		end
	end
	for k, v in pairs(_G) do
		if type(k) == "string" and k:match("^[%a_][%w_]*$") and not COMPUTED[k] then
			local tv = type(v)
			if tv == "number" or tv == "string" or tv == "boolean" or (tv == "table" and not getmetatable(v)) then
				if offers(v, vt, OFFERDEPTH, {OFFERBUDGET}) then
					names[#names+1] = k
				end
			end
		end
	end
	rootcache[vt] = {names = names, time = now}
	return names
end

--the keys of a table that are worth suggesting for a type: every index of a list, and names, whose value the type
--accepts or leads to one
local function tablekeys(t, vt)
	local keys = {}
	local n = #t
	for i = 1, math.min(n, 256) do
		if offers(t[i], vt, OFFERDEPTH-1, {OFFERBUDGET}) then
			keys[#keys+1] = i
		end
	end
	for k, v in pairs(t) do
		local tv = type(v)
		if tv == "number" or tv == "string" or tv == "boolean" or tv == "table" then
			local named = (type(k) == "string" and k:sub(1, 1) ~= "_")
			local odd = (type(k) == "number" and (k < 1 or k > n or k ~= math.floor(k)))
			if (named or odd) and offers(v, vt, OFFERDEPTH-1, {OFFERBUDGET}) then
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

--every animation number name the mappack's animations use (their "setnumber" actions, "ifnumber" conditions and
--"whennumber" triggers), and any that's set right now
local ANIMNUMBERPARTS = {setnumber = true, ifnumber = true, whennumber = true}
function customhud_animnumbernames()
	local names, seen = {}, {}
	local function add(name)
		if name ~= nil then
			name = tostring(name)
			if name ~= "" and not seen[name] and not name:find("[<>]") then
				seen[name] = true
				names[#names+1] = name
			end
		end
	end
	if type(animations) == "table" then
		for _, a in ipairs(animations) do
			for _, list in ipairs({a.triggers, a.conditions, a.actions}) do
				if type(list) == "table" then
					for _, v in ipairs(list) do
						if type(v) == "table" and ANIMNUMBERPARTS[v[1]] then
							add(v[2])
						end
					end
				end
			end
		end
	end
	if type(animationnumbers) == "table" then
		for name in pairs(animationnumbers) do
			add(name)
		end
	end
	table.sort(names, function(a, b)
		if a:lower() ~= b:lower() then
			return a:lower() < b:lower()
		end
		return a < b
	end)
	return names
end

local ANIMTAG = "<animnumber="

--an animation number tag being typed at the end of the text: the text before it, and the name typed so far (nil when
--there isn't one). In a literal text (a string's value, "template") the tag can come after anything, elsewhere it's the whole field
local function animtoken(text, vt)
	local before, tok = text:match("^(.-)(<[^<>]*)$")
	if not tok then
		return nil
	end
	if vt ~= "template" and before:match("%S") then
		return nil
	end
	local tl = tok:lower()
	if #tl <= #ANIMTAG then
		if ANIMTAG:sub(1, #tl) ~= tl then
			return nil
		end
		return before, ""
	end
	if tl:sub(1, #ANIMTAG) ~= ANIMTAG then
		return nil
	end
	return before, tok:sub(#ANIMTAG+1)
end

--the animation number tags for what's typed of a name: names starting with it first, then (from 2 letters on) ones
--that have it anywhere in them
local function animsuggestions(before, partial)
	local typed = partial:lower()
	local starts, contains = {}, {}
	for _, name in ipairs(customhud_animnumbernames()) do
		local nl = name:lower()
		local item = {text = ANIMTAG .. name .. ">", anim = name, before = before, strip = "^[^<>]*>"}
		if nl:sub(1, #typed) == typed then
			starts[#starts+1] = item
		elseif #typed >= 2 and nl:find(typed, 1, true) then
			contains[#contains+1] = item
		end
	end
	for _, item in ipairs(contains) do
		starts[#starts+1] = item
	end
	return starts
end

--works out the suggestions for the field's text: names starting with what's typed first, then (from 2 letters on)
--ones that have it anywhere in them. Only what the type (vt) can show is suggested: variables whose value it accepts
--(or that lead to one), pictures for the image type or with local asset ticked, and animation number tags while one
--is being typed (for every type that shows numbers, the text type included)
local keysuggestions

--marks suggestions as tags: picking one puts <var=key> after before. strip is what's taken off the text after the
--cursor when it's put in, so a tag that was already there is replaced instead of doubled
local function astags(items, before, strip)
	for _, item in ipairs(items) do
		item.before, item.template, item.strip = before, true, strip
	end
	return items
end

local INTAG = "^[^<>]*>" --the rest of a tag the cursor is in, up to and with its >
local INWORD = "^[%w_]*" --the rest of a word the cursor is in
local INKEY = "^[^<>%s]*" --the rest of a key the cursor is in

--the suggestions for a text of its own (a string's value, and a concat row's entry), from what's typed before the
--cursor: what's typed is shown as it is, but it still gets suggestions, and picking one puts in a tag.
-- * In an animation number tag that isn't closed yet, "<animnumber=co": animation number tags
-- * In a variable tag, "<var=mariocharacter[" (with or without the rest of it after the cursor): the keys, the same as
--   the value field
-- * Otherwise the word before the cursor, "'s lives": variables. Picking one replaces the word with <var=name>
local function templatesuggestions(text)
	local before, partial = animtoken(text, "template")
	if before then
		return animsuggestions(before, partial)
	end
	local tagbefore, inner = text:match("^(.-)<[vV][aA][rR]=([^<>]*)$")
	if tagbefore then
		return astags(keysuggestions(inner, "concat"), tagbefore, INTAG)
	end
	local wordbefore, word = text:match("^(.-)([%a_][%w_]*)$")
	if wordbefore and not wordbefore:match("[%w_]$") and not wordbefore:match("<$") then --(not while typing a tag's name)
		return astags(keysuggestions(word, "concat"), wordbefore, INWORD)
	end
	return {}
end

--the suggestions for the field's text before the cursor. In the value field, a variable is put in as a tag too,
--<var=name>, whether it was typed as a name, as a key (mariolives[) or in a tag that isn't closed yet (<var=mariol)
--every group name there is (see customhud_groupnames) for what's typed in the group field: names starting with it
--first, then (from 2 letters on) ones that have it anywhere in them. Each one shows how many elements are in it.
--With nothing typed, every name is suggested
local function groupsuggestions(text)
	local typed = text:lower()
	local names, counts = customhud_groupnames()
	local starts, contains = {}, {}
	for _, name in ipairs(names) do
		local nl = name:lower()
		local item = {text = name, pv = tostring(counts[name])}
		if nl == typed then
			--(already typed in full)
		elseif nl:sub(1, #typed) == typed then
			starts[#starts+1] = item
		elseif #typed >= 2 and nl:find(typed, 1, true) then
			contains[#contains+1] = item
		end
	end
	for _, item in ipairs(contains) do
		starts[#starts+1] = item
	end
	return starts
end

local function suggestions(text, vt, localasset)
	local items = {}
	if vt == "group" then
		return groupsuggestions(text)
	end
	if (vt == "template" or vt == "concat") and not localasset then
		return templatesuggestions(text)
	end
	if not localasset and vt ~= "image" and vt ~= "table" and vt ~= "colour" then
		local before, partial = animtoken(text, vt)
		if before then
			return animsuggestions(before, partial)
		end
	end
	if vt == "image" or localasset then
		return keysuggestions(text, vt, imagenames(localasset))
	end
	local lead, rest = text:match("^(%s*)(.*)$")
	local inner = rest:match("^<[vV][aA][rR]=([^<>]*)$")
	if inner then
		return astags(keysuggestions(inner, vt), lead, INTAG)
	end
	return astags(keysuggestions(rest, vt), lead, INKEY)
end

--the suggestions for a variable key being typed (or, given pictures, for a picture name)
keysuggestions = function(text, vt, pictures)
	local items = {}
	local keys, done, partial
	if pictures then
		keys = pictures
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
			keys = rootnames(vt)
		else
			local t = customhud_lookup(done)
			if type(t) ~= "table" then
				return items
			end
			keys = tablekeys(t, vt)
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
		local item = {key = k, text = ks, done = done, vt = vt}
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
--the field with a suggestion put in: var[n1][n2]. One that leads to a table gets a "[" after it, so its keys come up
--next (not for the table type, when the table itself can be shown). An animation number tag goes after the text
--before it
local function applysuggestion(item)
	if item.anim then
		return item.before .. item.text
	end
	if not item.done then
		return item.text --(an image name)
	end
	local s = customhud_keytext(itempath(item))
	if item.template then
		--a variable is always put in as a closed tag: <var=mariocharacter>. Typing [ before its > goes into it
		return item.before .. "<var=" .. s .. ">"
	end
	return s
end

--the entry the suggestions are for: the value field, or a concat row's entry (whichever was typed in last). Kept after
--typing stops, so the list can shrink away under it
local function valueinput()
	return guielements[AC.target or "customhudvalue"] or guielements["customhudvalue"]
end

--the entry being typed in that has suggestions, or nil: the value field, or a concat row's entry
local function typingtarget()
	local e = guielements["customhudvalue"]
	if e and e.active and e.inputting then
		return "customhudvalue"
	end
	for i = 1, ED.offsetrows or 0 do
		local c = concatnames(i)
		if guielements[c] and guielements[c].active and guielements[c].inputting then
			return c
		end
	end
	for i = 1, ED.ifrows or 0 do
		local _, v, _, c = COND.ifnames(i)
		for _, name in ipairs({v, c}) do
			if guielements[name] and guielements[name].active and guielements[name].inputting then
				return name
			end
		end
	end
	local g = guielements["customhudgroup"]
	if g and g.active and g.inputting then
		return "customhudgroup"
	end
	local cv = guielements["customhudcolvar"]
	if cv and cv.active and cv.inputting then
		return "customhudcolvar"
	end
	return nil
end

local AC_ROWH = 10 --a suggestion's height, in game pixels
local AC_BARW = 8 --the scroll bar's width. It sits right of the list, the same as a long dropdown's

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

--where the list sits, in game pixels: right under its entry, as wide as the value field (a concat entry is narrower,
--so its list runs on past it)
local function acbox(count)
	local e = valueinput()
	local x, y = e.x, e.y + 14
	local w = math.max(e.width, guielements["customhudvalue"].width)*8 + 5
	local h = count*AC_ROWH + 2
	return x, y, w, h
end

--the list's scroll bar: a GUI scrollbar, the same as a long dropdown's. Its value (0-1) is where the list is scrolled to
local function scrollbar()
	if not AC.bar then
		AC.bar = guielement:new("scrollbar", 0, 0, 40, AC_BARW, 30, 0, "ver")
		AC.bar.active = false
	end
	return AC.bar
end

--puts the scroll bar right of the list, along its whole height, the way a long dropdown's sits right of its list. Its
--handle is as tall as the part of the list that shows, at least 30 game pixels, the same as a dropdown's
local function placebar()
	local bar = scrollbar()
	local count = rowcount()
	local x, y, w, h = acbox(count)
	local view = count*AC_ROWH
	local range = scrollrange()
	local handle = math.min(h, math.max(30, math.min(1, view/(range+view))*h))
	bar.x, bar.y = x + w, y
	bar.height = handle
	bar.yrange = h - handle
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

--keeps the suggestion picked with the keyboard in view: the keyboard jumps straight there, like in a dropdown
local function scrolltosel()
	if not AC.keycursor then
		return
	end
	local view = rowcount()*AC_ROWH
	local top = (AC.keycursor-1)*AC_ROWH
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

--the suggestion (its place in AC.items) under the mouse
acrowat = function(mx, my)
	if not AC.open then
		return nil
	end
	local count = rowcount()
	local x, y, w, h = acbox(count)
	local gx, gy = mx/scale, my/scale
	if gx < x or gx >= x+w or gy < y+1 or gy >= y+h-1 then
		return nil
	end
	local i = math.floor((gy-y-1+getscroll())/AC_ROWH)+1
	if i < 1 or i > #AC.items then
		return nil
	end
	return i
end

--whether a point is on the scroll bar's column, right of the list
local function acbarat(mx, my)
	if not AC.open or not hasbar() then
		return false
	end
	local x, y, w, h = acbox(rowcount())
	local gx, gy = mx/scale, my/scale
	return gx >= x+w and gx < x+w+AC_BARW and gy >= y and gy < y+h
end

--the suggestion Up, Down and Tab start from: the one picked with the keyboard, otherwise the one under the mouse
--(nil when neither), like getdropdowncursor in gui.lua
local function accursor()
	if AC.keycursor then
		return AC.keycursor
	end
	return acrowat(love.mouse.getPosition())
end

--the mouse wheel scrolls the list the way a dropdown's long list scrolls (see guielement:wheelscroll in gui.lua):
--while the list is open and scrolls, every notch scrolls it, wherever the mouse is. It moves DROPDOWN_WHEEL_PIXELS
--screen pixels (less with a fine wheel or a touchpad), sliding there on the same curve, and a notch that comes in
--mid-slide carries on at the speed the list already has. The wheel lets go of the keyboard's suggestion.
--True when it scrolled the list (a list that doesn't scroll leaves the wheel to the rest of the tab)
acwheel = function(mx, my, dir)
	if not AC.open or not hasbar() then
		return false
	end
	local range = scrollrange()
	if range <= 0 then
		return false
	end
	if scrollbar().dragging then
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
	AC.keycursor = nil --the suggestion under the mouse takes over again
	return true
end

--a click on the scroll bar's column, the same as on a long dropdown's: on the handle it grabs it, and anywhere else on
--the column it does nothing. True when the click was on the column (it never goes on to anything under it)
acbarclick = function(mx, my)
	if not acbarat(mx, my) then
		return false
	end
	local bar = scrollbar()
	if bar:inhighlight(mx, my) then
		AC.wheelanim = nil --dragging takes over from a wheel slide
		bar:click(mx, my, "l")
	end
	AC.scroll = getscroll()
	return true
end

--puts suggestion i in (the one Up and Down picked, or the one under the mouse, or the first one when i is left out)
function customhud_autocompleteaccept(i)
	local item = AC.items[i or accursor() or 1]
	if not item then
		return false
	end
	local name = AC.target or "customhudvalue"
	local e = guielements[name]
	local applied = applysuggestion(item)
	if (item.template or item.anim) and e then
		--it replaces what's before the cursor, and the text after the cursor stays, less the rest of the tag (or word)
		--the cursor was in
		local after = e.value:sub(AC.cursor or (#e.value+1))
		if item.strip then
			after = after:gsub(item.strip, "", 1)
		end
		setinput(name, applied .. after)
		setcursor(e, #applied+1)
	else
		setinput(name, applied)
	end
	AC.keycursor = nil
	resetscroll()
	AC.key = false --(work the list out again for the new text)
	return true
end

acupdate = function(dt)
	local target = typingtarget()
	if target then
		AC.target = target
	end
	local e = target and guielements[target]
	local el = selectedelement()
	local wanted = false
	--(only while the entry shows in the column, see the scrolling column further up)
	if el and e and editor_gui_interaction_enabled() and e.y >= ED.viewtop and e.y+12 <= ED.viewbottom then
		--a concat entry suggests variable keys (and animation numbers), whatever the type, and the group field
		--suggests group names
		local vt = "concat"
		if target == "customhudgroup" then
			vt = "group"
		elseif target == "customhudcolvar" then
			vt = "colour" --(lists of 3 or 4 numbers)
		elseif target:sub(1, 11) == "customhudif" then
			vt = "string" --(an if row's sides: numbers, text, and true or false, put in as tags)
		end
		local localasset = false
		if target == "customhudvalue" then
			vt = CUSTOMHUD_TYPES[guielements["customhudtype"].var]
			localasset = (guielements["customhudlocal"].var == true)
			if vt == "string" then
				vt = "template" --(a string's value is a text of its own: tags can go anywhere in it)
			end
		end
		--suggestions come from what's typed before the cursor, so a tag can be gone into from the middle of the text
		local cursor = math.max(1, math.min(e.cursorpos or (#e.value+1), #e.value+1))
		local key = target .. "|" .. vt .. "|" .. tostring(localasset) .. "|" .. cursor .. "|" .. e.value
		if key ~= AC.key then
			AC.key = key
			AC.cursor = cursor
			AC.items = suggestions(e.value:sub(1, cursor-1), vt, localasset)
			AC.keycursor = nil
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
	if not wanted or (AC.keycursor and AC.keycursor > #AC.items) then
		AC.keycursor = nil
	end

	--the scroll bar: dragging it, or a wheel slide, moves the list
	local bar = scrollbar()
	local mx, my = love.mouse.getPosition()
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

	--the highlight, the same as a dropdown's: the suggestion picked with the keyboard until the mouse moves, otherwise
	--the one under the mouse (it changes as the list scrolls under it), otherwise none
	if AC.keycursor and AC.keymouse and (AC.keymouse[1] ~= mx or AC.keymouse[2] ~= my) then
		AC.keycursor = nil
	end
	AC.hover = acrowat(mx, my)
	acmarqueeupdate(dt)
	local high = AC.keycursor or AC.hover

	--the highlight glides to where its suggestion is on the screen and fades in and out, like a dropdown's (glidepill
	--in gui.lua), so it trails a little behind while the list scrolls
	local pill = AC.pill or {a = 0}
	AC.pill = pill
	local f = 1 - math.exp(-dt*24)
	if AC.open and high and AC.items[high] then
		local _, y = acbox(rowcount())
		local ty = y + 1 + (high-1)*AC_ROWH - AC.scroll
		if pill.a < 0.05 or not pill.y then
			pill.y = ty
		else
			pill.y = lerp(pill.y, ty, f)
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
	--Up and Down go on from the suggestion picked with the keyboard, or the one under the mouse, and wrap around like
	--a dropdown's. With neither, Down starts at the first and Up at the last
	if key == "down" or key == "up" then
		local i = accursor()
		if key == "down" then
			if i then
				i = i % n + 1
			else
				i = 1
			end
		else
			if i then
				i = (i - 2) % n + 1
			else
				i = n
			end
		end
		AC.keycursor = i
		AC.keymouse = {love.mouse.getPosition()}
		scrolltosel()
		return true
	elseif key == "tab" then
		return customhud_autocompleteaccept()
	elseif (key == "return" or key == "enter" or key == "kpenter") and AC.keycursor then
		return customhud_autocompleteaccept(AC.keycursor)
	elseif key == "escape" then
		AC.dismissed = valueinput().value --(comes back once the text changes)
		AC.open = false
		return true
	end
	return false
end

------------------------------------------------------------
-- course maker: suggestions too long for their row
------------------------------------------------------------

--A suggestion too long for its row isn't cut short: it runs on past the row's edge and fades out there. Hovered with the
--mouse for over a second, it scrolls right at CUSTOMHUD_MARQUEESPEED until its end shows, waits CUSTOMHUD_MARQUEEWAIT,
--scrolls back left to its start, waits again, and so on. Once it isn't hovered, it eases back (ease_out_quad) to its start
CUSTOMHUD_MARQUEEDELAY = 1 --seconds hovered before it starts scrolling
CUSTOMHUD_MARQUEESPEED = 8 --game pixels a second
CUSTOMHUD_MARQUEEWAIT = 2 --seconds it waits at each end
CUSTOMHUD_MARQUEEREVERTTIME = 0.25 --seconds it takes to ease back to its start
CUSTOMHUD_FADEWIDTH = 8 --game pixels: how wide the fade is at an edge the text runs past

AC.marquee = {} --by suggestion: {offset (game pixels scrolled), phase, wait, revert}

--how many game pixels suggestion i is wider than the room it has in its row (0 when it fits)
local function acoverflow(i)
	local item = AC.items[i]
	if not item then
		return 0
	end
	local _, _, w = acbox(rowcount())
	return math.max(0, utf8.len(item.text)*8 - (w-4))
end

--moves a scrolling suggestion on by dt seconds: right to its end, wait, left to its start, wait, and again. Time left
--over when it reaches an end or finishes waiting goes on into the next part, so every wait is exactly as long as it says
local function marqueeadvance(m, dt, over)
	m.offset = math.min(m.offset, over)
	local steps = 0
	while dt > 0 and steps < 16 do
		steps = steps + 1
		if m.phase == "right" then
			local need = (over - m.offset)/CUSTOMHUD_MARQUEESPEED
			if dt < need then
				m.offset = m.offset + CUSTOMHUD_MARQUEESPEED*dt
				dt = 0
			else
				m.offset = over
				dt = dt - math.max(0, need)
				m.phase, m.wait = "waitright", 0
			end
		elseif m.phase == "left" then
			local need = m.offset/CUSTOMHUD_MARQUEESPEED
			if dt < need then
				m.offset = m.offset - CUSTOMHUD_MARQUEESPEED*dt
				dt = 0
			else
				m.offset = 0
				dt = dt - need
				m.phase, m.wait = "waitleft", 0
			end
		else
			local need = CUSTOMHUD_MARQUEEWAIT - m.wait
			if dt < need then
				m.wait = m.wait + dt
				dt = 0
			else
				dt = dt - need
				if m.phase == "waitright" then
					m.phase = "left"
				else
					m.phase = "right"
				end
				m.wait = 0
			end
		end
	end
end

--acupdate runs this every frame, once it knows which suggestion is under the mouse
acmarqueeupdate = function(dt)
	if AC.marqueeitems ~= AC.items then
		AC.marquee = {} --(a new list: nothing in it has scrolled)
		AC.marqueeitems = AC.items
		AC.marqueehover = nil
	end
	local hover = nil
	if AC.open then
		hover = AC.hover
	end
	if hover ~= AC.marqueehover then
		AC.marqueehover = hover
		AC.hovertime = 0
	end
	local now = love.timer.getTime()
	local active = nil --the suggestion that scrolls this frame
	local activedt = 0
	if hover then
		local before = AC.hovertime
		AC.hovertime = before + dt
		if AC.hovertime > CUSTOMHUD_MARQUEEDELAY and acoverflow(hover) > 0 then
			active = hover
			activedt = math.min(dt, AC.hovertime - CUSTOMHUD_MARQUEEDELAY) --(it starts exactly a second in)
		end
	end
	if active then
		local m = AC.marquee[active]
		if not m or m.revert then
			--starts going right, from wherever it eased back to
			m = {offset = (m and m.offset) or 0, phase = "right", wait = 0}
			AC.marquee[active] = m
		end
		marqueeadvance(m, activedt, acoverflow(active))
	end
	--every other one eases back to its start
	for i, m in pairs(AC.marquee) do
		if i ~= active then
			if not m.revert then
				if m.offset > 0 then
					m.revert = {from = m.offset, start = now}
				else
					AC.marquee[i] = nil
				end
			end
			if m.revert then
				local t = (now - m.revert.start)/CUSTOMHUD_MARQUEEREVERTTIME
				if t >= 1 then
					AC.marquee[i] = nil
				else
					m.offset = m.revert.from*(1 - ease_out_quad(t))
				end
			end
		end
	end
end

--the shader that cuts a suggestion's text to its row and fades it out at the edges it runs past
local fadecode = [[
extern vec4 rect; //what shows: left, top, right, bottom (target pixels)
extern vec2 fade; //how wide the fade is at the left and right edges (target pixels), 0 for none
vec4 effect(vec4 color, Image tex, vec2 tc, vec2 sc)
{
	vec4 c = Texel(tex, tc)*color;
	float a = step(rect.x, sc.x)*step(sc.x, rect.z)*step(rect.y, sc.y)*step(sc.y, rect.w);
	if (fade.x > 0.0) a *= clamp((sc.x - rect.x)/fade.x, 0.0, 1.0);
	if (fade.y > 0.0) a *= clamp((rect.z - sc.x)/fade.y, 0.0, 1.0);
	c.a *= a;
	return c;
}
]]
local fadeshader
local fadesupported = true

--prints s at x, y (screen pixels in the current coordinates), showing only what's inside left..right and top..bottom
--(screen pixels too), faded over fadel and fader screen pixels at the left and right. False when shaders can't be used
local function printfaded(s, x, y, left, top, right, bottom, fadel, fader)
	if fadesupported and not fadeshader then
		local ok, shader = pcall(love.graphics.newShader, fadecode)
		if ok then
			fadeshader = shader
		else
			fadesupported = false
		end
	end
	if not fadeshader then
		return false
	end
	if right <= left or bottom <= top then
		return true --(nothing of it shows)
	end
	local x0, y0 = love.graphics.transformPoint(left, top)
	local x1, y1 = love.graphics.transformPoint(right, bottom)
	local ox = love.graphics.transformPoint(0, 0)
	local ux = love.graphics.transformPoint(1, 0)
	local unit = math.abs(ux - ox) --(the panel's pop scales it)
	fadeshader:send("rect", {math.min(x0, x1), math.min(y0, y1), math.max(x0, x1), math.max(y0, y1)})
	fadeshader:send("fade", {fadel*unit, fader*unit})
	local previous = love.graphics.getShader()
	love.graphics.setShader(fadeshader)
	properprintF(s, x, y)
	love.graphics.setShader(previous)
	return true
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
	--(the scroll bar sits right of the list, so the rows have its whole width)
	local items = AC.drawnitems or {}
	local count = AC.drawncount or 0
	if #items == 0 or count == 0 then
		return
	end
	local scroll = AC.drawnscroll or 0
	local x, y, w, h = acbox(count)
	local barw = 0
	local chars = math.floor((w-4-barw)/8)
	local top, bottom = y+1, y+h-1 --the part of the panel the rows show in
	local rows = {}
	--the highlight goes first, so it pops with the panel and sits under the text. It's cut to the panel
	table.insert(rows, {y = y, h = h, draw = function()
		local pill = AC.pill
		if pill and pill.a > 0.01 and pill.y then
			local py = pill.y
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
			--the text is cut to the row (and to the part of the list that shows, for a row cut in half at the top
			--or bottom) by the fade shader
			local left, right = x+2, x+w-2
			local cuttop, cutbottom = math.max(ry, top), math.min(ry+AC_ROWH, bottom)
			local name = item.text
			local over = math.max(0, utf8.len(name)*8 - (right-left))
			local m = AC.marquee[i]
			local offset = 0
			if m and AC.drawnitems == AC.items then
				offset = math.min(m.offset, over)
			end
			--it fades out at an edge only where it runs past it, and the fade grows in as it starts to
			local fadel = math.min(CUSTOMHUD_FADEWIDTH, offset)
			local fader = math.min(CUSTOMHUD_FADEWIDTH, over - offset)
			love.graphics.setColor(255, 255, 255)
			if not printfaded(name, (left-offset)*scale, (ry+1)*scale, left*scale, cuttop*scale, right*scale, cutbottom*scale, fadel*scale, fader*scale) then
				--(no shaders: cut short like before)
				if utf8.len(name) > chars then
					name = utf8.sub(name, 1, chars-1) .. "."
				end
				guiglass.beginround(x*scale, top*scale, (w-barw)*scale, (bottom-top)*scale, 0)
				properprintF(name, (x+2)*scale, (ry+1)*scale)
				guiglass.endround()
			end
			--the value it holds right now, in grey on the right, when the name leaves room for it
			if item.done or item.anim or item.pv then
				local pv
				if item.pv then
					pv = item.pv
				elseif item.anim then
					pv = preview(customhud_animnumber(item.anim))
				else
					pv = preview(customhud_lookup(itempath(item)))
				end
				local room = chars - utf8.len(name) - 1
				if pv ~= "" and room >= 2 then
					if utf8.len(pv) > room then
						pv = utf8.sub(pv, 1, room-1) .. "."
					end
					love.graphics.setColor(127, 127, 127)
					local px = x+w-2-barw-utf8.len(pv)*8
					if not printfaded(pv, px*scale, (ry+1)*scale, left*scale, cuttop*scale, right*scale, cutbottom*scale, 0, 0) then
						properprintF(pv, px*scale, (ry+1)*scale)
					end
				end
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

--the fallback when the whole course can't be drawn (see drawpreviewworld): the open course where the camera is, with
--only its custom background, background tiles, tiles and coins, in screen coordinates, so the preview's scale fits it
--into the preview like the HUD
local function drawpreviewmap()
	if not (map and mapwidth and mapheight and tilequads) then
		return
	end
	local xs, ys = xscroll or 0, yscroll or 0
	love.graphics.setColor(255, 255, 255)
	if rendercustombackground then
		rendercustombackground(xs, ys, scrollfactor, scrollfactory)
	end
	local x1, x2 = math.max(1, math.floor(xs)+1), math.min(mapwidth, math.floor(xs+width)+1)
	local y1, y2 = math.max(1, math.floor(ys)+1), math.min(mapheight, math.floor(ys+height)+2)
	local function drawat(img, quad, x, y)
		love.graphics.draw(img, quad, math.floor((x-1-xs)*16*scale), math.floor(((y-1-ys)*16-8)*scale), 0, scale, scale)
	end
	local function drawtileat(id, x, y)
		local q = tilequads[id]
		if not q or q.invisible then
			return
		end
		if q.coinblock and id < 90000 and coinblockimage and coinblockquads then
			drawat(coinblockimage, coinblockquads[spriteset][coinframe], x, y)
		elseif q.coin and id < 90000 and coinimage and coinquads then
			drawat(coinimage, coinquads[spriteset][coinframe], x, y)
		elseif id > 90000 and q.getquad then --animated tiles
			drawat(q.image, q:getquad(x, y), x, y)
		elseif q.image and q.quad then
			drawat(q.image, q.quad, x, y)
		end
	end
	for y = y1, y2 do
		for x = x1, x2 do
			local t = map[x] and map[x][y]
			if t then
				if bmap_on and t["back"] then
					local back = tonumber(t["back"])
					if back and back ~= 0 then
						drawtileat(back, x, y)
					end
				end
				local id = tonumber(t[1])
				if id and id ~= 0 then
					drawtileat(id, x, y)
				end
				if objects and objects["coin"] and objects["coin"][tilemap(x, y)] and coinimage and coinquads then
					drawat(coinimage, coinquads[spriteset][coinframe], x, y)
				end
			end
		end
	end
	love.graphics.setColor(255, 255, 255)
end
local safepreviewmap = guarded(drawpreviewmap, true)

--the whole course, the same way the Course Maker shows it behind its panel: the game draws it itself (game_draw), into
--a canvas the size of the screen, so everything is in it (players, enemies, entity icons, custom enemy previews, tracks,
--objects, foreground tiles, the custom foreground and the HUD where the game puts it). Drawing on a canvas of its own
--keeps the scissors the course sets for itself on the course, instead of cutting the panel
local previewcanvas, previewcanvasw, previewcanvash
local previewdrawing = false --(game_draw is running for the preview)

local function previewnothing()
end

local function getpreviewcanvas(w, h)
	if not previewcanvas or previewcanvasw ~= w or previewcanvash ~= h then
		previewcanvas = love.graphics.newCanvas(w, h)
		--shrunk into the preview smoothly, instead of dropping pixels
		previewcanvas:setFilter("linear", "nearest")
		previewcanvasw, previewcanvash = w, h
	end
	return previewcanvas
end

--draws the course into the preview's canvas and gives the canvas back, or nil when there's no course to draw. Everything
--it changes is put back, even when the course errors (the error is then passed on, for guarded's notice)
local function drawpreviewworld(bg)
	if previewdrawing or not (game_draw and map and mapwidth and mapheight and tilequads and objects) then
		return nil
	end
	local w = math.max(1, math.ceil(width*16*scale))
	local h = math.max(1, math.ceil(height*16*scale))
	local canvas = getpreviewcanvas(w, h)
	local previous = love.graphics.getCanvas()
	local depth = love.graphics.getStackDepth()
	local oldeditordraw = editor_draw

	previewdrawing = true
	love.graphics.push("all")
	love.graphics.setCanvas({canvas, stencil = true})
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setStencilTest()
	graphicsalphamult = 1 --(the panel's own fades go on the finished canvas, not twice; it goes back at the pop)
	love.graphics.clear(bg[1], bg[2], bg[3], 255)
	love.graphics.setColor(255, 255, 255)
	--the Course Maker's panel (and this tab with it) isn't drawn into its own preview
	editor_draw = previewnothing
	local ok, err = pcall(game_draw)
	editor_draw = oldeditordraw
	while love.graphics.getStackDepth() > depth+1 do
		love.graphics.pop()
	end
	love.graphics.pop()
	previewdrawing = false
	if love.graphics.getCanvas() ~= previous then
		if previous then
			love.graphics.setCanvas({previous, stencil = true})
		else
			love.graphics.setCanvas()
		end
	end
	if not ok then
		error(err, 0)
	end
	return canvas
end
local safepreviewworld = guarded(drawpreviewworld, true)

function customhud_editordraw()
	local cx = ED.cx or 70
	local has = selectedelement() ~= nil

	--preview mode only draws the preview and the bottom controls; the element editor stays hidden
	if not ED.previewmode then
	guielements["customhudadd"]:draw()
	guielements["customhudremove"]:draw()
	guielements["customhudup"]:draw()
	guielements["customhuddown"]:draw()

	if has then
		guielements["customhudelement"]:draw()

		--the column scrolls: everything in it is cut to the part that shows
		local scroll = ED.scroll or 0
		local ox, oy, ow, oh = love.graphics.getScissor()
		love.graphics.setScissor(ED.viewleft*scale, ED.viewtop*scale, (ED.barx-ED.viewleft)*scale, (ED.viewbottom-ED.viewtop)*scale)
		love.graphics.setColor(255, 255, 255)
		--the offsets are greyed out where they do nothing (text)
		local offsetavailable = customhud_offsetavailable()
		for _, l in ipairs(ED.rowlabels) do
			local ungrouped = l[5] and guielements["customhudgroup"].value == ""
			local unrounded = l[6] and CUSTOMHUD_SHAPES[guielements["customhudshape"].var] ~= "rounded"
			if (l[3] and not offsetavailable) or (l[4] and ED.editing) or ungrouped or unrounded then
				love.graphics.setColor(127, 127, 127)
			else
				love.graphics.setColor(255, 255, 255)
			end
			local key = l[1]
			if key == "rgba" and guielements["customhudcolourvar"].var then
				key = "value" --(the colour's row holds the variable instead of its numbers)
			end
			label(key, 10-(ED.hscroll or 0), l[2]-scroll+slideoffset(l[2]))
		end
		love.graphics.setColor(255, 255, 255)
		for _, g in ipairs(ED.glyphs) do
			if g[4] and (ED.editing or guielements["customhudgroup"].value == "") then
				love.graphics.setColor(127, 127, 127)
			else
				love.graphics.setColor(255, 255, 255)
			end
			properprintF(g[1], (g[2]-(ED.hscroll or 0))*scale, (g[3]-scroll+slideoffset(g[3]))*scale)
		end

		--the element's own fields are greyed out while a tag is being edited
		love.graphics.push()
		if ED.editing then
			graphicsalphamult = graphicsalphamult*0.5
		end
		guielements["customhudname"]:draw()
		guielements["customhudvalue"]:draw()
		guielements["customhudx"]:draw()
		guielements["customhudy"]:draw()
		guielements["customhudgroup"]:draw()
		love.graphics.pop()
		--the group's settings are greyed out without a group too
		love.graphics.push()
		if ED.editing or guielements["customhudgroup"].value == "" then
			graphicsalphamult = graphicsalphamult*0.5
		end
		guielements["customhudheading"]:draw()
		love.graphics.push()
		if CUSTOMHUD_SHAPES[guielements["customhudshape"].var] ~= "rounded" then
			graphicsalphamult = graphicsalphamult*0.5
		end
		guielements["customhudradius"]:draw()
		love.graphics.pop()
		guielements["customhudpadw"]:draw()
		guielements["customhudpadh"]:draw()
		guielements["customhudgroupanimated"]:draw()
		--(the lists open downwards, so the lower dropdowns are drawn first: an open list above goes over them)
		guielements["customhudheadinganchor"]:draw()
		guielements["customhudgroupanchor"]:draw()
		guielements["customhudshape"]:draw()
		love.graphics.pop()
		guielements["customhudmindigits"]:draw()
		guielements["customhudmaxdigits"]:draw()
		guielements["customhuddefault"]:draw()
		guielements["customhudstep"]:draw()
		if guielements["customhudcolourvar"].var then
			guielements["customhudcolvar"]:draw()
		else
			for _, name in ipairs(COLOURINPUTS) do
				guielements[name]:draw()
			end
		end
		guielements["customhudcolourvar"]:draw()

		--the if rows (the element's own: greyed out while a tag is being edited). A faint line goes across above every
		--row that starts with or, so the groups and joins (see customhud_conditionsmet) are easy to see
		love.graphics.push()
		if ED.editing then
			graphicsalphamult = graphicsalphamult*0.5
		end
		for i = 2, ED.ifrows or 0 do
			local j = COND.ifnames(i)
			if guielements[j].var == indexof(CUSTOMHUD_CONDITIONJOINS, "or", 2) and ED.ifrowy[i] then
				local ly = ED.ifrowy[i] - 1 - scroll + slideoffset(ED.ifrowy[i])
				love.graphics.setColor(255, 255, 255, 60)
				love.graphics.rectangle("fill", (10-(ED.hscroll or 0))*scale, ly*scale, ((ED.ifxx or 0) + 13 - 10)*scale, math.max(1, scale*0.5))
			end
		end
		love.graphics.setColor(255, 255, 255)
		for i = 1, ED.ifrows or 0 do
			local _, v, _, c, x, u, d, op, cl = COND.ifnames(i)
			guielements[op]:draw()
			guielements[v]:draw()
			if customhud_conditioncompareused(i) then
				guielements[c]:draw()
			end
			guielements[cl]:draw()
			guielements[x]:draw()
			guielements[u]:draw()
			guielements[d]:draw()
		end
		guielements["customhudifand"]:draw()
		guielements["customhudifor"]:draw()
		love.graphics.pop()

		--each offset row: its amount only shows for the ways that use one
		love.graphics.push() --(graphicsalphamult goes back at the pop, see accessibility.lua)
		if not offsetavailable then
			graphicsalphamult = graphicsalphamult*0.5
		end
		local concat = (ED.offsetmode == "concat")
		for i = 1, ED.offsetrows do
			local _, a, x, u, d = offsetnames(i)
			local c = concatnames(i)
			if concat then
				guielements[c]:draw()
			elseif customhud_offsetamountused(i) then
				guielements[a]:draw()
			end
			guielements[x]:draw()
			guielements[u]:draw()
			guielements[d]:draw()
		end
		guielements["customhudoffsetadd"]:draw()
		love.graphics.pop()
		--dropdowns last, so a closed one never sits under an input. The lower ones first, so an open one is on top
		guielements["customhudround"]:draw()
		love.graphics.push()
		if not offsetavailable then
			graphicsalphamult = graphicsalphamult*0.5
		end
		for i = ED.offsetrows, 1, -1 do
			if concat then
				guielements[select(2, concatnames(i))]:draw()
			else
				guielements[(offsetnames(i))]:draw()
			end
		end
		love.graphics.pop()
		--convert to string, greyed out where it does nothing (string, text and image)
		love.graphics.push()
		if not customhud_tostringavailable() or ED.editing then
			graphicsalphamult = graphicsalphamult*0.5
		end
		guielements["customhudtostring"]:draw()
		love.graphics.pop()
		love.graphics.setColor(255, 255, 255)
		guielements["customhudcolourof"]:draw() --(under type and align, so it's drawn before them)
		--the if rows' dropdowns, the lowest first (they're under pos and above the colour)
		love.graphics.push()
		if ED.editing then
			graphicsalphamult = graphicsalphamult*0.5
		end
		for i = ED.ifrows or 0, 1, -1 do
			local j, _, o = COND.ifnames(i)
			guielements[o]:draw()
			if i > 1 then
				guielements[j]:draw()
			end
		end
		love.graphics.pop()
		love.graphics.push()
		if ED.editing then
			graphicsalphamult = graphicsalphamult*0.5
		end
		guielements["customhudalign"]:draw()
		guielements["customhudtype"]:draw()
		love.graphics.pop()
		guielements["customhudediting"]:draw()
		if ox then
			love.graphics.setScissor(ox, oy, ow, oh)
		else
			love.graphics.setScissor()
		end
		if guielements["customhudscroll"].active then
			guielements["customhudscroll"]:draw()
		end
		if guielements["customhudhscroll"].active then
			guielements["customhudhscroll"]:draw()
		end
		love.graphics.push()
		if ED.editing then
			graphicsalphamult = graphicsalphamult*0.5
		end
		if guielements["customhudlocal"].active then
			guielements["customhudlocal"]:draw()
		end
		love.graphics.pop()
	else
		love.graphics.setColor(127, 127, 127)
		properprintF(TEXT["no elements yet:\npress + to add one"], 10*scale, 75*scale)
	end
	end --not previewmode: element editor

	--bottom bar: creator mode has save hud (and local asset, drawn with the fields); preview mode has open folder and
	--refresh data, with hide default hud above the preview
	local toggle = guielements["customhudtogglepreview"]
	if ED.previewmode then
		guielements["customhudreplace"]:draw()
		guielements["customhudopenfolder"]:draw()
		guielements["customhudrefresh"]:draw()
		--(save hud isn't on the bottom bar here, so the unsaved changes mark goes before the edit hud button)
		if ED.dirty then
			love.graphics.setColor(255, 127, 127)
			properprintF("*", (toggle.x-10)*scale, (ED.barbottomy+4)*scale)
			love.graphics.setColor(255, 255, 255)
		end
	else
		guielements["customhudsave"]:draw()
		if ED.dirty then
			love.graphics.setColor(255, 127, 127)
			properprintF("*", (guielements["customhudsave"].x+guielements["customhudsave"].width+12)*scale, (ED.barbottomy+4)*scale)
			love.graphics.setColor(255, 255, 255)
		end
	end
	toggle:draw()

	--the preview, in the editor's frame (only while preview mode is on)
	if ED.previewmode then
		love.graphics.setColor(255, 255, 255)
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
		--the whole course where the camera is, with the HUD in it, the same as the Course Maker shows it
		local canvas = safepreviewworld(bg)
		love.graphics.setScissor(ED.px*scale, ED.py*scale, ED.pw*scale, ED.ph*scale)
		if canvas then
			love.graphics.setColor(255, 255, 255)
			love.graphics.draw(canvas, 0, 0)
		else
			--it can't be drawn: the tiles alone, with the HUD over them. If those error too, the HUD is still drawn over
			--the sky colour
			safepreviewmap()
			love.graphics.setScissor(ED.px*scale, ED.py*scale, ED.pw*scale, ED.ph*scale)
			love.graphics.setColor(255, 255, 255)
			if hudvisible then
				love.graphics.push()
				drawHUD()
				love.graphics.pop()
			end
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

		--the hint, on one line under the preview, centred across the frame
		local hint = MODE.previewhint()
		local hintx = ED.frameleft + math.max(0, ((ED.frameright-ED.frameleft) - utf8.len(hint)*8)/2)
		love.graphics.setColor(127, 127, 127)
		properprintF(hint, hintx*scale, (ED.py+ED.ph+3)*scale)
	end
	--the value field's suggestions go over the other fields
	acdraw()
	love.graphics.setColor(255, 255, 255)
end

------------------------------------------------------------
-- crash protection
------------------------------------------------------------

--everything the rest of the game calls shows a red notice when it errors, instead of crashing the game
customhud_load = guarded(customhud_load)
customhud_save = guarded(customhud_save)
customhud_update = guarded(customhud_update)
customhud_editorload = guarded(customhud_editorload)
customhud_editoractivate = guarded(customhud_editoractivate)
customhud_editorupdate = guarded(customhud_editorupdate)
customhud_editordraw = guarded(customhud_editordraw, true)
customhud_editormousepressed = guarded(customhud_editormousepressed)
customhud_filedropped = guarded(customhud_filedropped)
customhud_autocompletekeypressed = guarded(customhud_autocompletekeypressed)
customhud_autocompleteaccept = guarded(customhud_autocompleteaccept)
customhud_refresh = guarded(customhud_refresh)
customhud_togglepreview = guarded(customhud_togglepreview)
customhud_addelement = guarded(customhud_addelement)
customhud_removeelement = guarded(customhud_removeelement)
customhud_moveelement = guarded(customhud_moveelement)
customhud_selectelement = guarded(customhud_selectelement)
customhud_addoffset = guarded(customhud_addoffset)
customhud_removeoffset = guarded(customhud_removeoffset)
customhud_addcondition = guarded(customhud_addcondition)
customhud_removecondition = guarded(customhud_removecondition)