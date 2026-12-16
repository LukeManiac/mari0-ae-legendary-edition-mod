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