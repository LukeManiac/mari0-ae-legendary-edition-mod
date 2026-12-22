musicchanger = class:new()

local playcount = 0 --goes up every time a music changer is switched on

function musicchanger:init(x, y, r, music)
	self.x = x
	self.y = y
	self.cox = x
	self.coy = y
	self.r = r
	local vars = {music}
	if music:find("|") then
		vars = music:split("|")
	end
	self.m = readlevelfilesafe(vars[1] or "")
	self.customn = vars[2] or 1
	self.music = "none"
	if self.m == "overworld" then
		self.music = "overworld"
	elseif self.m == "underground" then
		self.music = "underground"
	elseif self.m == "castle" then
		self.music = "castle"
	elseif self.m == "underwater" then
		self.music = "underwater"
	elseif self.m == "star" then
		self.music = "starmusic"
	elseif self.m == "custom" then
		if vars[2] then
			if custommusics[tonumber(self.customn) or 1] then
				self.music = custommusics[tonumber(self.customn) or 1]
			end
		else
			if custommusic then
				self.music = custommusic
			end
		end
	else
		self.music = mappackfolder .. "/" .. mappack .. "/" .. self.m
	end
	self.visible = ((vars[3] or "true") == "true")
	self.toppriority = (vars[4] == "true")
	self.on = false
	self.playorder = 0
	
	self.outtable = {}
end

function musicchanger:link()
	if #self.r > 3 then
		for j, w in pairs(outputs) do
			for i, v in pairs(objects[w]) do
				if tonumber(self.r[5]) == v.cox and tonumber(self.r[6]) == v.coy then
					v:addoutput(self)
				end
			end
		end
	end
end

function musicchanger:draw()
	if self.visible then
		love.graphics.setColor(255, 255, 255)
		love.graphics.draw(gateimg, gatequad[5], math.floor((self.x-1-xscroll)*16*scale), ((self.y-1-yscroll)*16-8)*scale, 0, scale, scale)
	end
end

--everything that's switched on and has toppriority. besides music changers, that's anything using
--a music changer's functions on itself, like a custom enemy
function musicchanger:gettopprioritylist()
	local list = {}
	for name, group in pairs(objects or {}) do
		for j, w in pairs(group) do
			if w.on and w.toppriority then
				table.insert(list, w)
			end
		end
	end
	return list
end

--the one in that list that was switched on last, nil if the list is empty
function musicchanger:gettoppriority()
	local newest = nil
	for i, w in ipairs(musicchanger:gettopprioritylist()) do
		if (not newest) or (w.playorder or 0) > (newest.playorder or 0) then
			newest = w
		end
	end
	return newest
end

function musicchanger:play()
	--a normal music changer replaces the other normal ones. top priority ones are never switched off by another
	if not self.toppriority then
		for j, w in pairs(objects["musicchanger"]) do
			if w ~= self and not w.toppriority then
				w:cease()
			end
		end
	end
	self.on = true
	playcount = playcount + 1
	self.playorder = math.max(self.playorder or 0, playcount) --an enemy can set a higher playorder to stay on top
	--a top priority song doesn't wait for the low time warning, it cuts it off
	if self.toppriority and queuelowtime and not levelfinished then
		lowtimesound:stop()
		queuelowtime = false
	end
	local top = musicchanger:gettoppriority()
	if top then
		playtopprioritychanger(top)
		return
	end
	if topprioritytheme() then
		return --a powerup or p-switch theme beats it: it starts when that's over (see updatemusicpriority)
	end
	stopmusic()
	music:stop(custommusic)
	playmusictrack(self.music)
end

function musicchanger:stop()
	musicchanger.cease(self) --self can be an enemy, which has no cease of its own
	local top = musicchanger:gettoppriority()
	if top then
		playtopprioritychanger(top)
	elseif self.toppriority then
		--hand back to a powerup theme, a normal music changer or the level music
		stopmusic()
		updatemusicpriority()
	elseif not topprioritytheme() then
		playmusic()
	end
end

function musicchanger:cease()
	self.on = false
	local top = musicchanger:gettoppriority()
	if not (top and top.music == self.music) then
		stopmusictrack(self.music) --(left alone if the top priority song is the same one)
	end
end

function musicchanger:input(t)
	if t == "off" then
		if self.on then
			musicchanger.stop(self)
		end
	elseif t == "on" then
		if not self.on then
			musicchanger.play(self)
		end
	else
		if self.on then
			musicchanger.stop(self)
		else
			musicchanger.play(self)
		end
	end
end