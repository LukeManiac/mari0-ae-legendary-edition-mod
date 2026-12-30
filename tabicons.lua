--Icon tab buttons for the options menu and the editor. The icons are drawn with strokes like the checkbox's tick mark
--(gui.lua), so they stay sharp at any scale. Every icon is laid out on a 9x9 grid of game pixels

tabicons = {}
tabicons.size = 9
tabicons.buttonwidth, tabicons.buttongap = 38, 4 --every tab button's box, and the space between two of them
tabicons.pickedcolor, tabicons.color = {0, 170, 0}, {0, 0, 0} --the open tab's button is green

--a round-ended line through the points {x1, y1, x2, y2, ...}
local function stroke(...)
	local p = {...}
	for i = 1, #p, 2 do
		if p[i+2] then
			love.graphics.line(p[i]*scale, p[i+1]*scale, p[i+2]*scale, p[i+3]*scale)
		end
		love.graphics.circle("fill", p[i]*scale, p[i+1]*scale, scale/2, 12)
	end
end

local function dot(x, y, r)
	love.graphics.circle("fill", x*scale, y*scale, r*scale, 16)
end

--the outline of a rectangle
local function box(x, y, w, h, r)
	love.graphics.rectangle("line", x*scale, y*scale, w*scale, h*scale, (r or 0)*scale, (r or 0)*scale)
end

local function ring(x, y, rx, ry)
	love.graphics.ellipse("line", x*scale, y*scale, rx*scale, (ry or rx)*scale, 24)
end

local icons = {
	controls = function() --gamepad
		love.graphics.rectangle("line", 0.5*scale, 1.75*scale, 8*scale, 5.5*scale, 2.25*scale, 2.25*scale)
		stroke(2, 4.5, 4, 4.5)
		stroke(3, 3.5, 3, 5.5)
		dot(5.8, 5.2, 0.6)
		dot(6.9, 3.8, 0.6)
	end,
	skins = function() --t-shirt
		stroke(3, 1.2, 1, 2.2, 0.6, 4.2, 2.2, 4.6, 2.2, 8, 6.8, 8, 6.8, 4.6, 8.4, 4.2, 8, 2.2, 6, 1.2,
			5.3, 2.4, 3.7, 2.4, 3, 1.2)
	end,
	misc = function() --sliders
		stroke(1, 1.8, 8, 1.8)
		stroke(1, 4.5, 8, 4.5)
		stroke(1, 7.2, 8, 7.2)
		dot(6, 1.8, 1.2)
		dot(3, 4.5, 1.2)
		dot(5, 7.2, 1.2)
	end,
	cheats = function() --lightning bolt
		stroke(5.3, 0.6, 1.8, 5, 4.3, 5, 3.6, 8.4, 7.2, 3.8, 4.6, 3.8, 5.3, 0.6)
	end,
	accessibility = function() --person with their arms out
		dot(4.5, 1.3, 1.15)
		stroke(1.2, 3.4, 4.5, 4, 7.8, 3.4)
		stroke(4.5, 4, 4.5, 5.6)
		stroke(2.8, 8.4, 4.5, 5.6, 6.2, 8.4)
	end,

	--mappack menu tabs
	["local"] = function() --folder
		stroke(0.8, 7.8, 0.8, 1.6, 3.4, 1.6, 4.4, 2.9, 8.2, 2.9, 8.2, 7.8, 0.8, 7.8)
	end,
	dlc = function() --download arrow over a tray
		stroke(4.5, 0.8, 4.5, 5.6)
		stroke(2.4, 3.6, 4.5, 5.8, 6.6, 3.6)
		stroke(1, 6.2, 1, 8.2, 8, 8.2, 8, 6.2)
	end,
	daily = function() --calendar
		box(0.8, 1.6, 7.4, 6.8, 0.8)
		stroke(0.8, 3.8, 8.2, 3.8)
		stroke(2.8, 0.7, 2.8, 2)
		stroke(6.2, 0.7, 6.2, 2)
		dot(3, 6, 0.7)
		dot(6, 6, 0.7)
	end,
	minigames = function() --die
		box(1, 1, 7, 7, 1.5)
		dot(2.9, 2.9, 0.75)
		dot(4.5, 4.5, 0.75)
		dot(6.1, 6.1, 0.75)
	end,

	--editor tabs
	main = function() --house
		stroke(0.8, 4.4, 4.5, 1, 8.2, 4.4)
		stroke(1.8, 4, 1.8, 8, 7.2, 8, 7.2, 4)
		stroke(4.5, 8, 4.5, 6)
	end,
	tiles = function() --four tiles
		box(1, 1, 2.8, 2.8)
		box(5.2, 1, 2.8, 2.8)
		box(1, 5.2, 2.8, 2.8)
		box(5.2, 5.2, 2.8, 2.8)
	end,
	tools = function() --hammer
		stroke(1.2, 7.8, 5.2, 3.8)
		stroke(3.8, 1.4, 7.6, 5.2)
		stroke(4.8, 0.9, 8.1, 4.2)
	end,
	maps = function() --folded map
		stroke(0.8, 2, 3.2, 1, 5.8, 2.2, 8.2, 1.2, 8.2, 7, 5.8, 8, 3.2, 6.8, 0.8, 7.8, 0.8, 2)
		stroke(3.2, 1, 3.2, 6.8)
		stroke(5.8, 2.2, 5.8, 8)
	end,
	custom = function() --pencil
		stroke(1, 8, 1.6, 5.6, 6, 1.2, 7.8, 3, 3.4, 7.4, 1, 8)
		stroke(4.8, 2.4, 6.6, 4.2)
	end,
	animations = function() --film strip
		box(0.8, 1.2, 7.4, 6.6, 0.8)
		stroke(2.6, 1.2, 2.6, 7.8)
		stroke(6.4, 1.2, 6.4, 7.8)
		stroke(0.8, 4.5, 2.6, 4.5)
		stroke(6.4, 4.5, 8.2, 4.5)
	end,

	--tiles subtabs (custom uses the pencil)
	all = function() --nine dots
		for x = 1.5, 7.5, 3 do
			for y = 1.5, 7.5, 3 do
				dot(x, y, 0.9)
			end
		end
	end,
	smb = function() --bricks
		box(0.8, 1.2, 7.4, 6.6)
		stroke(0.8, 3.4, 8.2, 3.4)
		stroke(0.8, 5.6, 8.2, 5.6)
		stroke(4.5, 1.2, 4.5, 3.4)
		stroke(2.6, 3.4, 2.6, 5.6)
		stroke(6.4, 3.4, 6.4, 5.6)
		stroke(4.5, 5.6, 4.5, 7.8)
	end,
	portal = function() --two portals
		ring(2.3, 4.5, 1.4, 3.4)
		ring(6.7, 4.5, 1.4, 3.4)
	end,
	animated = function() --play
		stroke(2.4, 1.2, 7.6, 4.5, 2.4, 7.8, 2.4, 1.2)
	end,
	objects = function() --cube
		stroke(4.5, 0.8, 8, 2.6, 8, 6.4, 4.5, 8.2, 1, 6.4, 1, 2.6, 4.5, 0.8)
		stroke(1, 2.6, 4.5, 4.4, 8, 2.6)
		stroke(4.5, 4.4, 4.5, 8.2)
	end,
	entities = function() --star
		stroke(4.5, 0.6, 5.6, 3.2, 8.4, 3.4, 6.3, 5.3, 7, 8.2, 4.5, 6.6, 2, 8.2, 2.7, 5.3, 0.6, 3.4, 3.4, 3.2, 4.5, 0.6)
	end,

	--custom subtabs (tiles uses the four tiles)
	graphics = function() --paint palette
		ring(4.5, 4.5, 3.9)
		dot(2.8, 3.6, 0.7)
		dot(4.6, 2.5, 0.7)
		dot(6.4, 3.6, 0.7)
		dot(5.6, 6.2, 1.1)
	end,
	backgrounds = function() --landscape
		box(0.8, 1.2, 7.4, 6.6, 0.8)
		dot(6, 3.3, 0.9)
		stroke(1.2, 7.4, 3.4, 4.4, 5, 6.4, 6, 5.4, 7.8, 7.4)
	end,
	sounds = function() --speaker
		stroke(1, 3.2, 2.6, 3.2, 4.8, 1.2, 4.8, 7.8, 2.6, 5.8, 1, 5.8, 1, 3.2)
		stroke(6.4, 3.2, 7, 4.5, 6.4, 5.8)
		stroke(7.6, 1.8, 8.6, 4.5, 7.6, 7.2)
	end,
	text = function() --letter T
		stroke(1.4, 2.6, 1.4, 1.2, 7.6, 1.2, 7.6, 2.6)
		stroke(4.5, 1.2, 4.5, 7.8)
		stroke(3, 7.8, 6, 7.8)
	end,
	enemies = function() --spiked ball
		dot(4.5, 4.5, 2.2)
		for i = 0, 7 do
			local a = i*math.pi/4
			stroke(4.5+math.cos(a)*2.6, 4.5+math.sin(a)*2.6, 4.5+math.cos(a)*4, 4.5+math.sin(a)*4)
		end
	end,

	--text subtabs
	hud = function() --screen with a bar along the top
		box(0.8, 1.2, 7.4, 6.6, 0.8)
		stroke(2.2, 3, 3.4, 3)
		stroke(5.4, 3, 6.8, 3)
	end,
	ending = function() --flag
		stroke(1.8, 1, 1.8, 8.4)
		stroke(1.8, 1.4, 7.8, 1.4, 6.4, 3.3, 7.8, 5.2, 1.8, 5.2)
	end,
	castle = function() --tower
		stroke(1.4, 8, 1.4, 1.4, 3, 1.4, 3, 2.8, 3.8, 2.8, 3.8, 1.4, 5.2, 1.4, 5.2, 2.8, 6, 2.8, 6, 1.4, 7.6, 1.4,
			7.6, 8, 1.4, 8)
		stroke(4.5, 8, 4.5, 6)
	end,
	levelscreen = function() --monitor
		box(0.8, 1, 7.4, 5.4, 0.8)
		stroke(4.5, 6.4, 4.5, 8)
		stroke(2.8, 8, 6.2, 8)
	end,
	customhud = function() --screen with a plus
		box(0.8, 1.2, 7.4, 6.6, 0.8)
		stroke(4.5, 2.8, 4.5, 6.2)
		stroke(2.8, 4.5, 6.2, 4.5)
	end,
}

--draws an icon with its top left corner at x, y (game pixels) in the current colour
function tabicons.draw(name, x, y)
	love.graphics.push()
	love.graphics.translate(x*scale, y*scale)
	love.graphics.setLineWidth(scale)
	love.graphics.setLineStyle("smooth")
	icons[name]()
	love.graphics.pop()
	love.graphics.setLineWidth(1)
end

--a tab button: an icon in a box buttonwidth wide, its name (label) shown when hovered. space is the button's padding,
--which makes it 11+2*space tall. Draw it with tabicons.drawbutton
local function drawicon(self, x, y, alpha)
	--white on the open tab, grey on the others until they're hovered
	local grey = 255
	if not self.tabpicked then
		grey = lerp(200, 255, self.hovermix or 0)
	end
	love.graphics.setColor(grey, grey, grey, alpha)
	tabicons.draw(self.tabicon, x + (tabicons.buttonwidth-tabicons.size)/2, y + 1 + self.space)
end

function tabicons.button(x, y, space, icon, label, func, args)
	--a button's box is 3+space*2 pixels wider than its width
	local button = guielement:new("button", x, y, "", func, space, args, 1, tabicons.buttonwidth-3-space*2)
	button.tabicon = icon
	button.tablabel = label
	button.drawcontent = drawicon
	button.tintstrength = 0.75 --darker than other buttons, so a cloud behind the glass doesn't hide the icon
	return button
end

function tabicons.drawbutton(button, picked)
	button.tabpicked = picked
	--the colour is only swapped for this draw: the editor keeps track of its open tab in fillcolor
	local fillcolor = button.fillcolor
	button.fillcolor = picked and tabicons.pickedcolor or tabicons.color
	button:draw()
	button.fillcolor = fillcolor
end

--the name of the button the mouse or the keyboard is on (whichever was used last), under it, popping in and out with a
--liquid jelly (guiglass.popup). Call it every
--frame with all of the menu's buttons on screen. owner is a table kept for that menu, and the box is kept between left
--and right (game pixels)
function tabicons.tooltip(owner, buttons, left, right)
	local mx, my = love.mouse.getPosition()
	local hovered, selected
	for _, button in ipairs(buttons) do
		if button.active and button:inhighlight(mx, my) then
			hovered = button
		end
		if button.active and button.forcehover then --selected with the keys
			selected = button
		end
	end
	--moving the mouse hands the name to the mouse, a new key selection hands it to the keyboard
	if owner.mx and (mx ~= owner.mx or my ~= owner.my) then
		owner.keys = false
	elseif owner.mx and selected ~= owner.selected then
		owner.keys = true
	end
	owner.mx, owner.my, owner.selected = mx, my, selected
	if owner.keys then
		hovered = selected
	end
	if DisableToolTips or guielement.getopendropdown() then
		hovered = nil
	end

	local button, sx, sy, alpha = guiglass.popup(owner, hovered)
	if not button then
		return
	end
	local w = utf8.len(button.tablabel)*8 + 6
	local x = button.x + (tabicons.buttonwidth - w)/2
	x = math.max(left or 0, math.min(x, (right or width*16) - w))
	guiglass.drawpopup(x, button.y + 13 + button.space*2, w, 12, {button.tablabel}, sx, sy, alpha)
end

------------------------------------------------------------
-- tab bar: one glass bar, an icon over a name in each tab, and a lens on the open tab. Press and drag to move the
-- lens, let go to open the tab under it. The behaviour follows the Tab Bar of bilalgursen/liquid-glass (MIT)
------------------------------------------------------------
tabicons.barheight = 16
--the options and mappack bars share one size: centre and width in game pixels (21 to 391)
tabicons.menubarx, tabicons.menubarwidth = 206, 370

local MINWIDTH, PADDING = 36, 8
local STIFFNESS, DAMPING = 380, 28 --the lens's spring
local bars = {}
local frame = 0 --counts updates, to tell when a bar stopped being drawn
local pending --a tab chosen by dragging, opened in tabicons.update so menus don't change while they're drawn

--the names are drawn smaller than the game's font, on whole screen pixels where possible
local function textsize(buttons, maxwidth)
	local steps = math.max(1, math.floor(scale*0.75 + 0.001))
	while true do
		local size = math.max(0.5, steps/scale)
		local widths, total = {}, 0
		for i, button in ipairs(buttons) do
			widths[i] = math.max(MINWIDTH, math.ceil(utf8.len(button.tablabel)*8*size) + PADDING)
			total = total + widths[i]
		end
		if total <= maxwidth then
			return size, widths, total
		end
		if size <= 0.5 then --long translations: every tab shrinks by the same amount
			local k = maxwidth/total
			for i = 1, #widths do
				widths[i] = widths[i]*k
			end
			return size*k, widths, maxwidth
		end
		steps = steps - 1
	end
end

--the bar draws its own buttons, so the menus' own draw loops mustn't draw them again
local function nodraw()
end

--places the buttons side by side, centred on cx, so their click boxes are the tabs you see. barwidth makes the whole
--bar that wide, otherwise it fits its names
function tabicons.layout(buttons, cx, y, barwidth)
	local maxwidth = width*16 - 8
	if barwidth then
		maxwidth = barwidth - 4 --the bar reaches 2 past the tabs on each side
	end
	local size, widths, total = textsize(buttons, maxwidth)
	if barwidth then --share the spare room equally
		local extra = (maxwidth - total)/#widths
		for i = 1, #widths do
			widths[i] = widths[i] + extra
		end
		total = maxwidth
	end
	local x = cx - total/2
	for i, button in ipairs(buttons) do
		--a button's box is 3+space*2 wider than its width, and 11+space*2 tall
		button.x, button.y = x, y
		button.space = (tabicons.barheight - 11)/2
		button.width = widths[i] - 3 - button.space*2
		button.slotwidth = widths[i]
		button.draw = nodraw
		x = x + widths[i]
	end
	return size, cx - total/2, total
end

local function usable(button)
	return button.active and not button.nohover
end

local function slotat(buttons, x)
	for i, button in ipairs(buttons) do
		if x < button.x + button.slotwidth then
			return i
		end
	end
	return #buttons
end

--follows the mouse: a press that starts on the bar holds the lens until the button comes up
local function track(bar, buttons, picked, left, total, y)
	local mx, my = love.mouse.getPosition()
	mx, my = mx/scale, my/scale
	local down = love.mouse.isDown(1)
	if down and not bar.wasdown then
		for _, button in ipairs(buttons) do
			if usable(button) and button:inhighlight(mx*scale, my*scale) then
				bar.held = true
			end
		end
	end
	bar.wasdown = down
	if bar.held and not down then
		bar.held = false
		local i = slotat(buttons, mx)
		if i ~= picked and usable(buttons[i]) and math.abs(my - (y + tabicons.barheight/2)) < 24 then
			pending = buttons[i]
		end
	end
	return mx, my
end

function tabicons.update()
	frame = frame + 1
	local button = pending
	if button then
		pending = nil
		local x, y = (button.x + button.slotwidth/2)*scale, (button.y + tabicons.barheight/2)*scale
		button:click(x, y, "l")
		button:unclick(x, y)
	end
end

--draws the bar. id names it, picked is the open tab's number, focused is true while the keyboard is on the row
function tabicons.bar(id, buttons, picked, cx, y, focused, barwidth)
	local size, left, total = tabicons.layout(buttons, cx, y, barwidth)
	local h = tabicons.barheight
	local now = love.timer.getTime()
	local bar = bars[id]
	if not bar or frame - bar.frame > 2 then --the menu was closed: start where the open tab is
		bar = {last = now, frame = frame, x = buttons[picked].x, w = buttons[picked].slotwidth, v = 0, press = 0, wasdown = love.mouse.isDown(1)}
		bars[id] = bar
	end
	local dt = math.min(now - bar.last, 1/20)
	bar.last, bar.frame = now, frame

	local mx, my = track(bar, buttons, picked, left, total, y)

	local target, targetw = buttons[picked].x, buttons[picked].slotwidth
	local pull = 0 --how far past an end of the bar it's dragged
	if bar.held then
		targetw = buttons[slotat(buttons, mx)].slotwidth
		target = math.max(left, math.min(mx - targetw/2, left + total - targetw))
		local over = math.max(left - mx, 0) - math.max(mx - left - total, 0)
		pull = -over/(1 + math.abs(over)/12)*0.5
	end

	local still = accessibility and accessibility.reducemotion
	if still then
		bar.x, bar.w, bar.v, bar.press = target, targetw, 0, 0
		pull = 0
	else
		for _ = 1, 4 do
			bar.v = bar.v + (STIFFNESS*(target - bar.x) - DAMPING*bar.v)*dt/4
			bar.x = bar.x + bar.v*dt/4
		end
		local f = 1 - math.exp(-dt*14)
		bar.w = lerp(bar.w, targetw, f)
		local presstarget = 0
		if bar.held then
			presstarget = 1
		end
		bar.press = lerp(bar.press, presstarget, f)
	end

	local r, g, b, a = love.graphics.getColor()
	love.graphics.push()
	love.graphics.translate((cx + pull/2)*scale, (y + h/2)*scale)
	love.graphics.scale(1 + bar.press*0.02 + math.abs(pull)/total, 1 + bar.press*0.04)
	love.graphics.translate(-cx*scale, -(y + h/2)*scale)

	--the bar, lit where it's pressed
	guiglass.panel((left - 2)*scale, y*scale, (total + 4)*scale, h*scale, h/2*scale, {
		tintstrength = 0.55, rimstrength = 0.6, shadow = 0.3, --the same clear glass as the menu boxes
		press = {(mx - left + 2)*scale, (my - y)*scale, bar.press},
	})

	--the lens: longer and thinner while it moves
	local stretch = math.min(math.abs(bar.v)*0.03, 14)
	local thin = stretch*0.12
	local rim, grow = 0.8, 0 --a little bigger while the keyboard is on the row
	if focused then
		rim, grow = 1, 1
	end
	guiglass.panel((bar.x - stretch/2 - grow)*scale, (y + 0.5 + thin/2 - bar.press)*scale, (bar.w + stretch + grow*2)*scale,
		(h - 1 - thin + bar.press*2)*scale, (h/2)*scale,
		{tint = tabicons.pickedcolor, tintstrength = 0.8, rimstrength = rim, shadow = 0.25})

	for i, button in ipairs(buttons) do
		local center = button.x + button.slotwidth/2
		--how much of the lens is over this tab: it magnifies and brightens what's under it
		local under = math.max(0, 1 - math.abs(bar.x + bar.w/2 - center)/button.slotwidth)
		local grey = 190 + 65*under
		if usable(button) and button:inhighlight(mx*scale, my*scale) then
			grey = 255
		end
		love.graphics.push()
		love.graphics.translate(center*scale, (y + h/2)*scale)
		love.graphics.scale(1 + under*0.06)
		love.graphics.translate(-center*scale, -(y + h/2)*scale)
		love.graphics.setColor(grey, grey, grey, 255)
		tabicons.draw(button.tabicon, center - tabicons.size/2, y + 0.5)
		love.graphics.translate((center - utf8.len(button.tablabel)*4*size)*scale, (y + h - 0.5 - 8*size)*scale)
		love.graphics.scale(size)
		properprintF(button.tablabel, 0, 0)
		love.graphics.pop()
	end
	love.graphics.pop()
	love.graphics.setColor(r, g, b, a)
end