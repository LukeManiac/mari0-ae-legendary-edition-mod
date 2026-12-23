dialogbox = class:new()

function dialogbox:init(text, speaker, color)
	self.text = string.lower(text)
	self.speaker = string.lower(speaker)
	self.timer = 0
	self.curchar = 0
	self.chartimer = 0

	if color then
		self.color = textcolors[color] or textcolors["orange"]
	end
	
	self.lifetime = 5
	self.chardelay = 0.05

	--insert special phrases
	self.speaker = self.speaker:gsub("%%player%%",playername)
	self.text = self.text:gsub("%%player%%",playername)
	
	--initialize colors
	local curcolor = {255, 255, 255}
	local newcolor = true
	local i = 1
	self.textcolors = {}
	while i <= #self.text do
		if string.sub(self.text, i, i) == "%" then
			local j = i
			repeat
				j = j + 1
			until string.sub(self.text, j, j) == "%" or j > #self.text
			
			local colorstring = string.sub(self.text, i+1, j-1)
			local comma = colorstring:find(",")
			if comma then
				--color
				curcolor = colorstring:split(",")
				newcolor = true
			else
				i = i + 1
				j = i-1
			end
			
			--take out that string
			self.text = string.sub(self.text, 1, i-1) .. string.sub(self.text, j+1)
		else
			if newcolor then
				self.textcolors[i] = {tonumber(curcolor[1]), tonumber(curcolor[2]), tonumber(curcolor[3])}
				newcolor = false
			end
			i = i + 1
		end
	end
end

function dialogbox:update(dt)
	if self.curchar < #self.text then
		self.chartimer = self.chartimer + dt
		while self.chartimer > self.chardelay do
			self.curchar = self.curchar + 1
			self.chartimer = self.chartimer - self.chardelay
			playsound(dialogsound)
		end
	else
		self.timer = self.timer + dt
		if self.timer > self.lifetime then
			return true
		end
	end
end

function dialogbox:draw()
	local boxheight = 45
	local margin = 4
	local lineheight = 10
	local tagheight = 0 --the speaker's tag sits under the box, which moves up to make room for it
	local tagpadding = 0
	local properprintfunc = properprint
	if hudoutline then properprintfunc = properprintbackground end
	if self.speaker and #self.speaker ~= 0 then
		tagheight = 14
		tagpadding = (tagheight-lineheight)/2
	end
	local boxy = statusoverlaytop()-boxheight-margin-tagheight --above any status overlays
	guiglass.window(scale*margin, boxy*scale, (width*16-margin*2)*scale, boxheight*scale)
	love.graphics.setColor(255, 255, 255)
	
	local availablepixelsx = width*16-margin*2-6
	local availablepixelsy = boxheight-5
	
	local charsx = math.floor(availablepixelsx / 8)
	local charsy = math.floor(availablepixelsy / lineheight)
	
	for i = 1, self.curchar do
		local x = math.fmod(i-1, charsx)+1
		local y = math.ceil(i/charsx)
		
		if y <= charsy then
			if self.textcolors[i] then
				love.graphics.setColor(self.textcolors[i])
			end
			properprintfunc(string.sub(self.text, i, i), (7+(x-1)*8)*scale, (boxy+4+(y-1)*lineheight)*scale)
		else
			--abort!
			self.curchar = #self.text
		end
	end
	
	if self.speaker and #self.speaker ~= 0 then
		local tagwidth = 5+#self.speaker*8
		local tagx = (width*16-tagwidth)/2 --centred on the screen
		guiglass.box(tagx*scale, (boxy+boxheight)*scale, tagwidth*scale, tagheight*scale, 5*scale, 1, {rimstrength = 0.55})
		
		love.graphics.setColor(self.color or textcolors["orange"])
		properprintfunc(self.speaker, (tagx+2)*scale, (boxy+boxheight+tagpadding+2)*scale)
	end
end