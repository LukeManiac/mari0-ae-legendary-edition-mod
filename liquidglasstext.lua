--Endless 3D motion graphics behind the intro texts, in the style of an After Effects title background.
--One scene is rolled when the game boots (its type, colours, camera and layout are all random) and it runs
--for as long as the intro is on screen. Nothing remembers the last launch, so a type can come up twice in a row.
--Everything is drawn in game pixels with a tiny perspective camera and no assets. The shaders turn the intro
--texts into liquid glass coloured from the picture behind them (intromotion.glasstext).
intromotion = {}

local W, H = 400, 224
local CX, CY = W/2, H/2
local FOCAL = 240
local NEAR = 24
local FADEIN = 0.6 --the scene comes up out of black
local REDUCED_SPEED = 0.15 --accessibility: reduce motion

local rng
local scene
local clock
local bokeh
local gradientmesh, glowmesh
local canvas --the scene without the darkening behind the texts
local blurred --ever smaller copies of canvas; the last one is what the texts take their colour from (liquidglasstext)

local function random(a, b)
	return lerp(a, b, rng:random())
end

local function randomsign()
	return rng:random() < 0.5 and -1 or 1
end

local function ease(p)
	p = math.max(0, math.min(1, p))
	return p*p*(3-2*p)
end

--h in turns, s and v 0-1, returns {r, g, b} 0-255
local function hsv(h, s, v)
	h = (h % 1)*6
	local i = math.floor(h)
	local f = h - i
	local p, q, t = v*(1-s), v*(1-s*f), v*(1-s*(1-f))
	local r, g, b
	if i == 0 then r, g, b = v, t, p
	elseif i == 1 then r, g, b = q, v, p
	elseif i == 2 then r, g, b = p, v, t
	elseif i == 3 then r, g, b = p, q, v
	elseif i == 4 then r, g, b = t, p, v
	else r, g, b = v, p, q end
	return {r*255, g*255, b*255}
end

local function mix(a, b, p)
	return {a[1]+(b[1]-a[1])*p, a[2]+(b[2]-a[2])*p, a[3]+(b[3]-a[3])*p}
end

local function setcolor(c, alpha, shade)
	shade = shade or 1
	love.graphics.setColor(math.min(255, c[1]*shade), math.min(255, c[2]*shade), math.min(255, c[3]*shade), 255*math.max(0, math.min(1, alpha)))
end

----------------------------------------------------------------
-- 3D helpers
----------------------------------------------------------------

--yaw around y, then pitch around x, then roll around z
local function rotate(x, y, z, yaw, pitch, roll)
	local c, s = math.cos(yaw), math.sin(yaw)
	x, z = x*c + z*s, z*c - x*s
	c, s = math.cos(pitch), math.sin(pitch)
	y, z = y*c - z*s, y*s + z*c
	c, s = math.cos(roll), math.sin(roll)
	return x*c - y*s, x*s + y*c, z
end

local function project(x, y, z)
	local k = FOCAL/z
	return CX + x*k, CY + y*k, k
end

--fades things out as they get close to the camera or far away from it
local function depthfade(z, far)
	return math.max(0, math.min(1, (z-NEAR)/60))*math.max(0, math.min(1, (far-z)/(far*0.4)))
end

--a solid is {verts = {{x, y, z}, ...}, faces = {{vertex indices}, ...}}, convex and centred on its origin.
--Every face is wound so that its normal points outwards
local function orient(solid)
	for _, face in ipairs(solid.faces) do
		local a, b, c = solid.verts[face[1]], solid.verts[face[2]], solid.verts[face[3]]
		local ux, uy, uz = b[1]-a[1], b[2]-a[2], b[3]-a[3]
		local vx, vy, vz = c[1]-a[1], c[2]-a[2], c[3]-a[3]
		local nx, ny, nz = uy*vz-uz*vy, uz*vx-ux*vz, ux*vy-uy*vx
		local mx, my, mz = 0, 0, 0
		for _, i in ipairs(face) do
			mx, my, mz = mx + solid.verts[i][1], my + solid.verts[i][2], mz + solid.verts[i][3]
		end
		if nx*mx + ny*my + nz*mz < 0 then
			for i = 1, math.floor(#face/2) do
				face[i], face[#face-i+1] = face[#face-i+1], face[i]
			end
		end
	end
	return solid
end

--every triangle of verts whose sides are all the length of the shortest edge (tetrahedron, octahedron, icosahedron)
local function triangulated(verts)
	local function dist(i, j)
		local a, b = verts[i], verts[j]
		return math.sqrt((a[1]-b[1])^2 + (a[2]-b[2])^2 + (a[3]-b[3])^2)
	end
	local edge = math.huge
	for i = 1, #verts do
		for j = i+1, #verts do
			edge = math.min(edge, dist(i, j))
		end
	end
	local faces = {}
	for i = 1, #verts do
		for j = i+1, #verts do
			for k = j+1, #verts do
				if dist(i, j) < edge*1.01 and dist(j, k) < edge*1.01 and dist(i, k) < edge*1.01 then
					table.insert(faces, {i, j, k})
				end
			end
		end
	end
	return orient({verts = verts, faces = faces})
end

local PHI = (1+math.sqrt(5))/2
local CUBE = orient({
	verts = {{-1,-1,-1}, {1,-1,-1}, {1,1,-1}, {-1,1,-1}, {-1,-1,1}, {1,-1,1}, {1,1,1}, {-1,1,1}},
	faces = {{1,2,3,4}, {5,6,7,8}, {1,2,6,5}, {4,3,7,8}, {1,4,8,5}, {2,3,7,6}},
})
local SOLIDS = {
	CUBE,
	triangulated({{1,1,1}, {1,-1,-1}, {-1,1,-1}, {-1,-1,1}}),
	triangulated({{1.6,0,0}, {-1.6,0,0}, {0,1.6,0}, {0,-1.6,0}, {0,0,1.6}, {0,0,-1.6}}),
	triangulated({
		{0,1,PHI}, {0,-1,PHI}, {0,1,-PHI}, {0,-1,-PHI}, {1,PHI,0}, {-1,PHI,0},
		{1,-PHI,0}, {-1,-PHI,0}, {PHI,0,1}, {-PHI,0,1}, {PHI,0,-1}, {-PHI,0,-1},
	}),
}

local LIGHT = {-0.45, -0.7, -0.55}

--draws the faces of a solid that look at the camera. points are its vertices in camera space, all in front of it
local function drawsolid(points, faces, color, alpha, edgecolor)
	for _, face in ipairs(faces) do
		local a, b, c = points[face[1]], points[face[2]], points[face[3]]
		local ux, uy, uz = b[1]-a[1], b[2]-a[2], b[3]-a[3]
		local vx, vy, vz = c[1]-a[1], c[2]-a[2], c[3]-a[3]
		local nx, ny, nz = uy*vz-uz*vy, uz*vx-ux*vz, ux*vy-uy*vx
		if nx*a[1] + ny*a[2] + nz*a[3] < 0 then
			local length = math.sqrt(nx*nx + ny*ny + nz*nz)
			local lit = math.max(0, (nx*LIGHT[1] + ny*LIGHT[2] + nz*LIGHT[3])/length)
			local polygon = {}
			for _, i in ipairs(face) do
				local sx, sy = project(points[i][1], points[i][2], points[i][3])
				table.insert(polygon, sx)
				table.insert(polygon, sy)
			end
			setcolor(color, alpha, 0.3 + 0.8*lit)
			love.graphics.polygon("fill", polygon)
			setcolor(edgecolor, alpha*0.8)
			love.graphics.polygon("line", polygon)
		end
	end
end

local function drawglow(x, y, rx, ry, color, alpha)
	setcolor(color, alpha)
	love.graphics.draw(glowmesh, x, y, 0, rx, ry)
end

----------------------------------------------------------------
-- scene types. Each has new(scene), and draw(scene, t, alpha)
----------------------------------------------------------------

local kinds = {}

--glassy polyhedra tumbling towards the camera
kinds.shapes = {
	new = function(s)
		s.speed = random(55, 110)
		s.items = {}
		for i = 1, 20 do
			s.items[i] = {
				x = randomsign()*random(50, 280), y = random(-160, 160), z = random(0, 640),
				size = random(10, 26), solid = SOLIDS[rng:random(#SOLIDS)],
				yaw = random(0, 2*math.pi), pitch = random(0, 2*math.pi),
				vyaw = random(-1.4, 1.4), vpitch = random(-1.4, 1.4),
				color = mix(s.color1, s.color2, rng:random()),
			}
		end
	end,
	draw = function(s, t, alpha)
		local visible = {}
		for _, item in ipairs(s.items) do
			local z = (item.z - t*s.speed) % 640 + 60
			table.insert(visible, {item = item, z = z})
		end
		table.sort(visible, function(a, b) return a.z > b.z end)
		for _, v in ipairs(visible) do
			local item = v.item
			local x, y = rotate(item.x, item.y, 0, 0, 0, t*s.roll)
			local points = {}
			for i, p in ipairs(item.solid.verts) do
				local px, py, pz = rotate(p[1]*item.size, p[2]*item.size, p[3]*item.size,
					item.yaw + t*item.vyaw, item.pitch + t*item.vpitch, 0)
				points[i] = {px + x, py + y, pz + v.z}
			end
			local fade = depthfade(v.z, 700)
			if v.z - item.size*2 > NEAR then
				drawsolid(points, item.solid.faces, item.color, alpha*fade*0.85, s.accent)
			end
		end
	end,
}

--a twisting tunnel of polygons, flown through for ever
kinds.tunnel = {
	new = function(s)
		s.sides = ({3, 4, 5, 6, 8, 32})[rng:random(6)]
		s.speed = random(90, 180)
		s.twist = random(0.05, 0.22)*randomsign()
		s.radius = random(95, 140)
		s.bend = random(20, 70)
	end,
	draw = function(s, t, alpha)
		local spacing, count = 34, 22
		local travelled = t*s.speed
		local offset = travelled % spacing
		local first = math.floor(travelled/spacing)
		local nextring
		for i = count, 1, -1 do
			local z = i*spacing - offset + NEAR
			local id = first + i --stays with its ring as the ring comes closer
			local bendx = math.sin(id*0.21)*s.bend*math.min(1, z/400)
			local bendy = math.cos(id*0.17)*s.bend*math.min(1, z/400)
			local turn = id*s.twist + t*s.roll
			local ring = {}
			for k = 0, s.sides-1 do
				local a = turn + k*2*math.pi/s.sides
				local sx, sy = project(math.cos(a)*s.radius + bendx, math.sin(a)*s.radius + bendy, z)
				ring[#ring+1] = sx
				ring[#ring+1] = sy
			end
			local fade = depthfade(z, count*spacing)*alpha
			local color = id % 4 == 0 and s.accent or mix(s.color1, s.color2, (math.sin(id*0.45)+1)/2)
			love.graphics.setLineWidth(math.max(0.6, math.min(5, 150/z)))
			setcolor(color, fade)
			love.graphics.polygon("line", ring)
			if nextring and s.sides <= 8 then
				love.graphics.setLineWidth(0.6)
				setcolor(color, fade*0.45)
				for k = 1, #ring, 2 do
					love.graphics.line(ring[k], ring[k+1], nextring[k], nextring[k+1])
				end
			end
			nextring = ring
		end
		drawglow(CX, CY, 70, 70, s.color2, alpha*0.6)
	end,
}

--drifting points, joined up when they're near each other
kinds.plexus = {
	new = function(s)
		s.points = {}
		for i = 1, 80 do
			s.points[i] = {
				x = random(-230, 230), y = random(-140, 140), z = random(-170, 170),
				phase = random(0, 2*math.pi), speed = random(0.4, 1.2), size = random(0.8, 2),
			}
		end
		s.spin = random(0.15, 0.4)*randomsign()
	end,
	draw = function(s, t, alpha)
		local moved = {}
		for i, p in ipairs(s.points) do
			local x = p.x + math.sin(t*p.speed + p.phase)*22
			local y = p.y + math.cos(t*p.speed*0.8 + p.phase)*22
			local z = p.z + math.sin(t*p.speed*0.6 + p.phase*2)*22
			x, y, z = rotate(x, y, z, t*s.spin, math.sin(t*0.4)*0.25, t*s.roll)
			z = z + 360 - math.min(120, t*30) --a slow push in
			local sx, sy, k = project(x, y, z)
			moved[i] = {x, y, z, sx, sy, k, p.size}
		end
		local reach = 90
		love.graphics.setLineWidth(0.6)
		for i = 1, #moved do
			local a = moved[i]
			for j = i+1, #moved do
				local b = moved[j]
				local dx, dy, dz = a[1]-b[1], a[2]-b[2], a[3]-b[3]
				local d = dx*dx + dy*dy + dz*dz
				if d < reach*reach then
					local near = 1 - math.sqrt(d)/reach
					local fade = depthfade((a[3]+b[3])/2, 700)
					setcolor(s.color1, alpha*near*fade)
					love.graphics.line(a[4], a[5], b[4], b[5])
				end
			end
		end
		for _, p in ipairs(moved) do
			if p[3] > NEAR then
				local fade = depthfade(p[3], 700)*alpha
				drawglow(p[4], p[5], p[7]*p[6]*6, p[7]*p[6]*6, s.color2, fade*0.5)
				setcolor(s.accent, fade)
				love.graphics.circle("fill", p[4], p[5], p[7]*p[6])
			end
		end
	end,
}

--flying over an endless wire landscape towards a setting sun
kinds.terrain = {
	new = function(s)
		s.speed = random(70, 140)
		s.height = random(55, 110)
		s.ceiling = rng:random() < 0.3
		s.offsetx, s.offsety = random(0, 100), random(0, 100)
	end,
	draw = function(s, t, alpha)
		local cols, rows, cellx, cellz = 26, 18, 30, 34
		local travelled = t*s.speed
		local offset = travelled % cellz
		local first = math.floor(travelled/cellz)

		drawglow(CX, CY, 130, 90, s.color2, alpha*0.8)
		setcolor(s.accent, alpha*0.85)
		love.graphics.circle("fill", CX, CY - 8, 30, 40)

		for side = s.ceiling and -1 or 1, 1, 2 do
			local farther
			for j = rows, 1, -1 do
				local z = j*cellz - offset + NEAR
				local row = {}
				for i = 0, cols do
					local x = (i - cols/2)*cellx
					local valley = math.max(0, math.min(1, (math.math.abs(x)-40)/160)) --a clear way down the middle
					local n = love.math.noise(i*0.27 + s.offsetx, (first+j)*0.27 + s.offsety)
					local sx, sy = project(x, side*(75 - n*n*s.height*valley*1.8), z)
					row[#row+1] = sx
					row[#row+1] = sy
				end
				local fade = math.max(0, math.min(1, (rows*cellz - z)/(rows*cellz*0.35)))*alpha
				if farther then
					--solid ground hides what's behind the hills
					setcolor(s.ground, fade*0.9)
					for i = 1, #row-3, 2 do
						love.graphics.polygon("fill", row[i], row[i+1], row[i+2], row[i+3], farther[i+2], farther[i+3])
						love.graphics.polygon("fill", row[i], row[i+1], farther[i+2], farther[i+3], farther[i], farther[i+1])
					end
					love.graphics.setLineWidth(0.6)
					setcolor(s.color1, fade*0.6)
					for i = 1, #row, 2 do
						love.graphics.line(row[i], row[i+1], farther[i], farther[i+1])
					end
				end
				love.graphics.setLineWidth(0.9)
				setcolor(mix(s.color1, s.color2, j/rows), fade)
				love.graphics.line(row)
				farther = row
			end
		end
	end,
}

--a floor of blocks with a wave running through it, seen from a turning camera
kinds.blocks = {
	new = function(s)
		s.spin = random(0.12, 0.3)*randomsign()
		s.wave = random(2.5, 4.5)
		s.sourcex, s.sourcez = random(-3, 3), random(-3, 3)
		s.pitch = random(0.5, 0.8)
	end,
	draw = function(s, t, alpha)
		local n, spacing, half = 5, 40, 15
		local yaw = 0.6 + t*s.spin
		local columns = {}
		for gx = -n, n do
			for gz = -n, n do
				local d = math.sqrt((gx-s.sourcex)^2 + (gz-s.sourcez)^2)
				local rise = (math.sin(d*0.9 - t*s.wave)+1)/2
				local x, y, z = rotate(gx*spacing, 0, gz*spacing, yaw, 0, 0)
				table.insert(columns, {x = x, z = z, rise = rise})
			end
		end
		table.sort(columns, function(a, b) return a.z > b.z end) --far ones first
		local cp, sp = math.cos(s.pitch), math.sin(s.pitch)
		for _, c in ipairs(columns) do
			local h = 14 + c.rise*55
			local points = {}
			local inview = true
			for i, v in ipairs(CUBE.verts) do
				local x, y, z = rotate(v[1]*half, 0, v[3]*half, yaw, 0, 0)
				x, z = x + c.x, z + c.z
				y = v[2] < 0 and (40 - h) or 70
				--tip the floor towards the camera (screen y points down)
				y, z = y*cp - z*sp, y*sp + z*cp + 420
				if z < NEAR then
					inview = false
					break
				end
				points[i] = {x, y + 40, z}
			end
			if inview then
				local color = mix(s.color1, s.color2, c.rise)
				drawsolid(points, CUBE.faces, color, alpha*depthfade(points[1][3], 800)*0.75, s.accent)
			end
		end
	end,
}

--glowing ribbons swirling along looping paths
kinds.ribbons = {
	new = function(s)
		s.items = {}
		for i = 1, 6 do
			s.items[i] = {
				ax = random(110, 210), ay = random(50, 120), az = random(60, 150),
				fx = random(0.5, 1.4), fy = random(0.7, 1.9), fz = random(0.4, 1.2),
				px = random(0, 2*math.pi), py = random(0, 2*math.pi), pz = random(0, 2*math.pi),
				width = random(5, 13), speed = random(0.9, 1.7),
				color = mix(s.color1, s.color2, rng:random()),
			}
		end
		s.spin = random(0.2, 0.5)*randomsign()
	end,
	draw = function(s, t, alpha)
		local segments = 48
		love.graphics.setBlendMode("add")
		for _, r in ipairs(s.items) do
			local last
			for k = 0, segments do
				local u = t*r.speed - k*0.045
				local x, y, z = rotate(math.sin(u*r.fx + r.px)*r.ax, math.sin(u*r.fy + r.py)*r.ay, math.sin(u*r.fz + r.pz)*r.az,
					t*s.spin, 0.2, t*s.roll)
				local sx, sy, scalez = project(x, y, z + 340)
				if last then
					local dx, dy = sx - last.sx, sy - last.sy
					local length = math.sqrt(dx*dx + dy*dy)
					if length > 0.001 then
						--the ribbon's width flips over as it goes, so it looks like it twists
						local w = r.width*scalez*(1 - k/segments)*(0.25 + 0.75*math.abs(math.sin(u*2.3)))
						local ox, oy = -dy/length*w, dx/length*w
						local lastox, lastoy = last.ox or ox, last.oy or oy
						setcolor(r.color, alpha*(1 - k/segments)*0.8, 0.6 + 0.4*math.abs(math.sin(u*2.3)))
						love.graphics.polygon("fill", last.sx+lastox, last.sy+lastoy, sx+ox, sy+oy, sx-ox, sy-oy)
						love.graphics.polygon("fill", last.sx+lastox, last.sy+lastoy, sx-ox, sy-oy, last.sx-lastox, last.sy-lastoy)
						last = {sx = sx, sy = sy, ox = ox, oy = oy}
					end
				else
					drawglow(sx, sy, 16*scalez, 16*scalez, r.color, alpha*0.8)
					last = {sx = sx, sy = sy}
				end
			end
		end
		love.graphics.setBlendMode("alpha")
	end,
}

local kindnames = {"shapes", "tunnel", "plexus", "terrain", "blocks", "ribbons"}

----------------------------------------------------------------
-- 94 more scenes
--
--Each one is a few lines that say where things are at time t. Five engines do the drawing:
--  cloud:   dots          f(i, n, t, r) -> x, y, z
--  surface: wire sheets   f(u, v, t) -> x, y, z                          (u, v run from 0 to 1)
--  curve:   glowing lines f(u, k, t, K) -> x, y, z                       (u along line k of K)
--  swarm:   solids        f(i, n, t, r) -> x, y, z, size, turnx, turny
--  rings:   polygons      f(i, n, t) -> x, y, z, radius, angle, flat
--The middle of the world is (0, 0, 0), y points down the screen, and r holds three random numbers (0-1) per thing.
----------------------------------------------------------------

local TAU = 2*math.pi
local GOLD = 2.39996323 --the golden angle
local DIST, FAR = 340, 800
local TETRA, OCTA, ICOSA = SOLIDS[2], SOLIDS[3], SOLIDS[4]

local function frac(x)
	return x - math.floor(x)
end

local function noise(a, b, c)
	return love.math.noise(a, b, c or 0)*2 - 1
end

----------------------------------------------------------------
-- engines
----------------------------------------------------------------

--what every variant rolls when it's picked
local function setup(s, opt)
	s.spin = random(0.18, 0.45)*randomsign()
	s.tilt = opt.tilt or random(-0.45, 0.45)
	s.pace = random(0.8, 1.25)
	s.r = {}
	for i = 1, opt.n or 0 do
		s.r[i] = {random(0, 1), random(0, 1), random(0, 1)}
	end
end

--the camera: face on variants only sway, so a flat picture never turns edge on
local function camera(s, opt, t)
	local yaw = opt.face and math.sin(t*0.7)*0.45 or t*s.spin
	local roll = t*s.roll*0.6
	local zoom = opt.zoom or 1.15
	return function(x, y, z)
		x, y, z = rotate(x*zoom, y*zoom, z*zoom, yaw, s.tilt, roll)
		return x, y, z + DIST
	end
end

local engines = {}

function engines.cloud(s, opt, t, alpha)
	local cam = camera(s, opt, t)
	local n, size = opt.n, opt.size or 2
	local lastx, lasty
	love.graphics.setLineWidth(0.6)
	for i = 1, n do
		local x, y, z = cam(opt.f(i, n, t*s.pace, s.r[i]))
		if z > NEAR then
			local sx, sy, k = project(x, y, z)
			local fade = depthfade(z, FAR)*alpha
			local color = mix(s.color1, s.color2, i/n)
			if opt.link and lastx then
				setcolor(color, fade*0.35)
				love.graphics.line(lastx, lasty, sx, sy)
			end
			local radius = size*k
			if i % 7 == 0 then
				drawglow(sx, sy, radius*5, radius*5, color, fade*0.55)
			end
			setcolor(color, fade)
			love.graphics.circle("fill", sx, sy, radius, 8)
			lastx, lasty = sx, sy
		else
			lastx = nil
		end
	end
end

function engines.surface(s, opt, t, alpha)
	local cam = camera(s, opt, t)
	local nu, nv = opt.nu or 32, opt.nv or 16
	local grid = {}
	for j = 0, nv do
		local row = {}
		for i = 0, nu do
			local x, y, z = cam(opt.f(i/nu, j/nv, t*s.pace))
			if z > NEAR then
				local sx, sy = project(x, y, z)
				row[i] = {sx, sy, depthfade(z, FAR)}
			end
		end
		grid[j] = row
	end
	love.graphics.setLineWidth(0.7)
	local function join(a, b, color, strength)
		if a and b then
			setcolor(color, alpha*strength*(a[3] + b[3])/2)
			love.graphics.line(a[1], a[2], b[1], b[2])
		end
	end
	for j = 0, nv do
		local color = mix(s.color1, s.color2, j/nv)
		for i = 0, nu do
			join(grid[j][i], grid[j][i+1], color, 0.9)
			if j < nv then
				join(grid[j][i], grid[j+1][i], color, 0.45)
			end
		end
	end
end

function engines.curve(s, opt, t, alpha)
	local cam = camera(s, opt, t)
	local lines, segments = opt.lines or 1, opt.segments or 180
	love.graphics.setBlendMode("add")
	for k = 1, lines do
		local color = mix(s.color1, s.color2, lines > 1 and (k-1)/(lines-1) or 0)
		local lastx, lasty, lastfade
		local head = frac(t*s.pace*0.35 + k/lines)
		for i = 0, segments do
			local u = i/segments
			local x, y, z = cam(opt.f(u, k, t*s.pace, lines))
			if z > NEAR then
				local sx, sy = project(x, y, z)
				local fade = depthfade(z, FAR)
				--a pulse of light runs along every line
				local pulse = math.max(0, 1 - frac(head - u)*5)
				if lastx then
					love.graphics.setLineWidth(0.8 + pulse*1.8)
					setcolor(color, alpha*math.min(fade, lastfade)*(0.4 + pulse*0.6))
					love.graphics.line(lastx, lasty, sx, sy)
				end
				if i == math.floor(head*segments) then
					drawglow(sx, sy, 11, 11, color, alpha*fade*0.8)
				end
				lastx, lasty, lastfade = sx, sy, fade
			else
				lastx = nil
			end
		end
	end
	love.graphics.setBlendMode("alpha")
end

function engines.swarm(s, opt, t, alpha)
	local cam = camera(s, opt, t)
	local n, solid = opt.n, opt.solid or CUBE
	local items = {}
	for i = 1, n do
		local x, y, z, size, turnx, turny = opt.f(i, n, t*s.pace, s.r[i])
		x, y, z = cam(x, y, z)
		if z - size*2 > NEAR then
			table.insert(items, {x = x, y = y, z = z, size = size, turnx = turnx or 0, turny = turny or 0, i = i})
		end
	end
	table.sort(items, function(a, b) return a.z > b.z end)
	love.graphics.setLineWidth(0.6)
	for _, item in ipairs(items) do
		local points = {}
		for p, v in ipairs(solid.verts) do
			local px, py, pz = rotate(v[1]*item.size, v[2]*item.size, v[3]*item.size, item.turny, item.turnx, 0)
			points[p] = {px + item.x, py + item.y, pz + item.z}
		end
		drawsolid(points, solid.faces, mix(s.color1, s.color2, item.i/n), alpha*depthfade(item.z, FAR)*0.8, s.accent)
	end
end

function engines.rings(s, opt, t, alpha)
	local cam = camera(s, opt, t)
	local n, sides = opt.n, opt.sides or 36
	love.graphics.setBlendMode("add")
	for i = 1, n do
		local cx, cy, cz, radius, angle, flat = opt.f(i, n, t*s.pace)
		local polygon, fade = {}, 1
		for k = 0, sides-1 do
			local a = angle + k*TAU/sides
			--a star's every other corner is pulled in
			local reach = (opt.star and k % 2 == 1) and radius*opt.star or radius
			local dx, dy, dz = math.cos(a)*reach, math.sin(a)*reach, 0
			if flat then
				dy, dz = 0, dy
			end
			local x, y, z = cam(cx + dx, cy + dy, cz + dz)
			if z <= NEAR then
				polygon = nil
				break
			end
			local sx, sy = project(x, y, z)
			polygon[#polygon+1] = sx
			polygon[#polygon+1] = sy
			fade = math.min(fade, depthfade(z, FAR))
		end
		if polygon then
			love.graphics.setLineWidth(0.9)
			setcolor(mix(s.color1, s.color2, i/n), alpha*fade*0.85)
			love.graphics.polygon("line", polygon)
		end
	end
	love.graphics.setBlendMode("alpha")
end

--puts a scene in the generator's list
local function add(engine, name, opt)
	assert(not kinds[name], "two intro scenes are called " .. name)
	kinds[name] = {
		new = function(s)
			setup(s, opt)
		end,
		draw = function(s, t, alpha)
			engines[engine](s, opt, t, alpha)
		end,
	}
	table.insert(kindnames, name)
end

----------------------------------------------------------------
-- clouds of dots (28)
----------------------------------------------------------------

--evenly spread over a ball
local function ball(i, n)
	local y = 1 - 2*(i-0.5)/n
	local r = math.sqrt(1 - y*y)
	return math.cos(i*GOLD)*r, y, math.sin(i*GOLD)*r
end

add("cloud", "breathing globe", {n = 420, f = function(i, n, t)
	local x, y, z = ball(i, n)
	local r = 130 + math.sin(t*2.2 + y*5)*14
	return x*r, y*r, z*r
end})

add("cloud", "spiky globe", {n = 500, f = function(i, n, t)
	local x, y, z = ball(i, n)
	local r = 105 + math.max(0, noise(x*2.5 + t*0.6, y*2.5, z*2.5))*110
	return x*r, y*r, z*r
end})

add("cloud", "spiral galaxy", {n = 600, tilt = 0.85, size = 1.5, f = function(i, n, t, r)
	local d = r[1]^0.7*230
	local a = (i % 3)*TAU/3 + d*0.028 + t*(0.9 - d/400) + (r[2]-0.5)*0.7
	return math.cos(a)*d, (r[3]-0.5)*26*(1 - d/240), math.sin(a)*d
end})

add("cloud", "double helix", {n = 260, tilt = 0.1, size = 2.6, f = function(i, n, t)
	local half = math.floor(n/2)
	local u = ((i-1) % half)/half
	local a = u*TAU*4 + t*1.6 + (i > half and math.pi or 0)
	return (u-0.5)*520, math.sin(a)*75, math.cos(a)*75
end})

add("cloud", "warp speed", {n = 420, face = true, tilt = 0, f = function(i, n, t, r)
	local a, d = r[1]*TAU, 25 + r[2]*260
	return math.cos(a)*d, math.sin(a)*d, 420 - frac(r[3] + t*0.55)*660
end})

add("cloud", "snowfall", {n = 380, tilt = 0, f = function(i, n, t, r)
	local y = frac(r[2] + t*0.09*(0.6 + r[3]))*400 - 200
	return (r[1]-0.5)*520 + math.sin(t + r[3]*TAU)*18, y, (r[3]-0.5)*300
end})

add("cloud", "rising embers", {n = 320, tilt = 0, size = 1.7, f = function(i, n, t, r)
	local u = frac(r[1] + t*(0.12 + r[2]*0.18))
	return (r[3]-0.5)*440*(0.4 + u*0.6) + noise(i*0.3, t*0.7)*45, 200 - u*400, noise(i*0.7, t*0.5)*120
end})

add("cloud", "fountain", {n = 450, tilt = 0.3, size = 2.4, f = function(i, n, t, r)
	local u = frac(r[1] + t*0.45)
	local a, v = r[2]*TAU, 80 + r[3]*220
	return math.cos(a)*v*u, 170 - 880*u + 820*u*u, math.sin(a)*v*u
end})

add("cloud", "whirlpool", {n = 500, tilt = 0.75, size = 1.7, f = function(i, n, t, r)
	local u = frac(r[1] + t*0.13)
	local d = 250*(1-u) + 8
	local a = r[2]*TAU + u*9 + t*0.8
	return math.cos(a)*d, u*u*170 - 50, math.sin(a)*d
end})

add("cloud", "twister", {n = 480, tilt = -0.1, size = 1.8, f = function(i, n, t, r)
	local h = frac(r[1] + t*0.11)
	local d = 18 + h*h*150 + r[3]*16
	local a = r[2]*TAU + t*(4 - h*2.5)
	return math.cos(a)*d + math.sin(h*5 + t)*28, 180 - h*360, math.sin(a)*d
end})

add("cloud", "atom", {n = 270, size = 3.2, f = function(i, n, t)
	local orbit = i % 3
	local a = (i/n)*TAU*3 + t*(1.4 + orbit*0.4)
	local x, y, z = math.cos(a)*170, math.sin(a)*55, 0
	return rotate(x, y, z, 0, 0, orbit*math.pi/3)
end})

add("cloud", "planet rings", {n = 650, tilt = 0.45, size = 1.4, f = function(i, n, t, r)
	if i <= 260 then
		local x, y, z = ball(i, 260)
		return x*78, y*78, z*78
	end
	local d = 120 + r[1]*110
	local a = r[2]*TAU + t*70/d
	return math.cos(a)*d, (r[3]-0.5)*3, math.sin(a)*d
end})

add("cloud", "wave field", {n = 576, tilt = 0.55, size = 1.8, f = function(i, n, t)
	local x, z = (i-1) % 24, math.floor((i-1)/24)
	return (x-11.5)*22, math.sin(x*0.55 + t*2.4)*22 + math.cos(z*0.7 + t*1.7)*22 + 40, (z-11.5)*22
end})

add("cloud", "rain ripples", {n = 576, tilt = 0.65, size = 1.8, f = function(i, n, t)
	local x, z = ((i-1) % 24 - 11.5)*22, (math.floor((i-1)/24) - 11.5)*22
	local y = 0
	for drop = 0, 2 do
		local age = frac(t*0.4 + drop/3)
		local seed = math.floor(t*0.4 + drop/3) + drop*17
		local d = math.sqrt((x - noise(seed*0.71, 3)*200)^2 + (z - noise(seed*0.37, 9)*200)^2)
		local off = d - age*260
		if math.abs(off) < 35 then
			y = y - math.cos(off/35*math.pi/2)*40*(1-age)
		end
	end
	return x, y + 40, z
end})

add("cloud", "cube lattice", {n = 343, size = 2.2, f = function(i, n, t)
	local j = i-1
	local x, y, z = j % 7 - 3, math.floor(j/7) % 7 - 3, math.floor(j/49) - 3
	local push = 36 + math.sin(t*1.8 - (math.abs(x) + math.abs(y) + math.abs(z))*0.7)*12
	return x*push, y*push, z*push
end})

add("cloud", "lorenz storm", {n = 420, link = true, size = 1.3, zoom = 1, f = function(i, n, t)
	--the butterfly path is worked out once, then flown along
	local path = intromotion.lorenz
	if not path then
		path = {}
		local x, y, z = 0.1, 0, 0
		for step = 1, 2400 do
			x, y, z = x + 10*(y-x)*0.006, y + (x*(28-z) - y)*0.006, z + (x*y - 8/3*z)*0.006
			path[step] = {x*8.5, (25-z)*7, y*4.5}
		end
		intromotion.lorenz = path
	end
	local p = path[(i*3 + math.floor(t*90)) % #path + 1]
	return p[1], p[2], p[3]
end})

add("cloud", "firework bursts", {n = 480, tilt = 0, size = 1.8, face = true, f = function(i, n, t, r)
	local burst = i % 4
	local age = frac(t*0.55 + burst*0.27)
	local seed = math.floor(t*0.55 + burst*0.27) + burst*31
	local x, y, z = ball(math.floor((i-1)/4) + 1, n/4)
	local d = (1 - (1-age)^3)*(75 + r[1]*25)
	return noise(seed*0.53, 1)*230 + x*d, noise(seed*0.83, 5)*110 + y*d + age*age*60, z*d
end})

add("cloud", "heartbeat", {n = 420, face = true, tilt = 0, size = 2, f = function(i, n, t, r)
	local a = i/n*TAU*3
	local beat = 1 + math.max(0, math.sin(t*5))^8*0.16
	local s = (8.5 + (i % 3)*1.1)*beat
	local x = 16*math.sin(a)^3
	local y = -(13*math.cos(a) - 5*math.cos(2*a) - 2*math.cos(3*a) - math.cos(4*a))
	return x*s, y*s, (r[1]-0.5)*40
end})

add("cloud", "torus knot beads", {n = 300, size = 2.8, link = true, f = function(i, n, t)
	local a = i/n*TAU + t*0.25
	local d = 115 + math.cos(a*7)*50
	return math.cos(a*3)*d, math.sin(a*7)*55, math.sin(a*3)*d
end})

add("cloud", "sunflower", {n = 520, face = true, tilt = 0, f = function(i, n, t)
	local d = math.sqrt(i/n)*225
	local a = i*GOLD + t*0.35
	return math.cos(a)*d, math.sin(a)*d, math.sin(d*0.06 - t*3)*30
end})

add("cloud", "bubble column", {n = 260, tilt = 0, size = 3, f = function(i, n, t, r)
	local u = frac(r[1] + t*(0.08 + r[3]*0.1))
	local column = (i % 5) - 2
	return column*105 + math.sin(u*12 + r[2]*TAU)*24, 200 - u*400, (r[2]-0.5)*140
end})

add("cloud", "fireflies", {n = 150, size = 2.4, f = function(i, n, t, r)
	return noise(i*1.3, t*0.25)*270, noise(i*2.1, t*0.25, 4)*170, noise(i*0.9, t*0.25, 8)*170
end})

add("cloud", "exploding cube", {n = 486, size = 1.8, f = function(i, n, t)
	local j = i-1
	local face, k = math.floor(j/81), j % 81
	local a, b = (k % 9 - 4)*24, (math.floor(k/9) - 4)*24
	local w = 108*(1 + math.max(0, math.sin(t*1.4 - (math.abs(a) + math.abs(b))*0.008))*0.55)
	if face % 2 == 1 then w = -w end
	if face < 2 then return w, a, b end
	if face < 4 then return a, w, b end
	return a, b, w
end})

add("cloud", "spiral staircase", {n = 360, tilt = 0.2, size = 2.2, f = function(i, n, t)
	local step = math.floor((i-1)/6)
	local along = (i-1) % 6
	local u = frac(step/60 + t*0.04)
	local a = u*TAU*3.5
	local d = 40 + along*24
	return math.cos(a)*d, 190 - u*380, math.sin(a)*d
end})

add("cloud", "comet shower", {n = 360, tilt = 0, face = true, f = function(i, n, t, r)
	local comet = (i-1) % 12
	local tail = math.floor((i-1)/12)/30
	local u = frac(comet*0.618 + t*0.28) - tail*0.16
	local lane = frac(comet*0.377)*520 - 260
	return lane + 260 - u*520, u*440 - 220, noise(comet*3.1, 2)*90
end})

add("cloud", "magnet field", {n = 480, size = 1.5, f = function(i, n, t)
	local line = (i-1) % 16
	local u = frac(math.floor((i-1)/16)/30 + t*0.07)
	local th = 0.06 + u*(math.pi - 0.12)
	local d = 210*math.sin(th)^2
	local a = line*TAU/16
	return d*math.sin(th)*math.cos(a), -d*math.cos(th), d*math.sin(th)*math.sin(a)
end})

add("cloud", "nebula", {n = 520, size = 2.3, f = function(i, n, t, r)
	local x, y, z = ball(i, n)
	local d = 40 + r[1]*190
	return x*d + noise(x*2, t*0.3)*55, y*d*0.6 + noise(y*2, t*0.3, 3)*55, z*d + noise(z*2, t*0.3, 7)*55
end})

add("cloud", "equaliser dots", {n = 512, tilt = 0.15, size = 2.2, face = true, f = function(i, n, t)
	local column, level = (i-1) % 32, math.floor((i-1)/32)
	local height = (noise(column*0.33, t*1.8) + 1)/2*16
	if level > height then level = height - frac(level*0.37) end
	return (column-15.5)*16, 130 - level*17, 0
end})

----------------------------------------------------------------
-- wire surfaces (24)
----------------------------------------------------------------

add("surface", "rolling doughnut", {nu = 36, nv = 14, f = function(u, v, t)
	local a, b = u*TAU, v*TAU + t
	local d = 130 + math.cos(b)*55
	return math.cos(a)*d, math.sin(b)*55, math.sin(a)*d
end})

add("surface", "mobius strip", {nu = 48, nv = 8, tilt = 0.5, f = function(u, v, t)
	local a = u*TAU
	local w = (v-0.5)*110
	local half = a/2 + t*0.9
	local d = 150 + w*math.cos(half)
	return math.cos(a)*d, w*math.sin(half), math.sin(a)*d
end})

add("surface", "klein bottle", {nu = 40, nv = 18, zoom = 1.05, f = function(u, v, t)
	local a, b = u*TAU, v*TAU + t*0.6
	local d = 4 + math.cos(a/2)*math.sin(b) - math.sin(a/2)*math.sin(2*b)
	return d*math.cos(a)*30, (math.sin(a/2)*math.sin(b) + math.cos(a/2)*math.sin(2*b))*48, d*math.sin(a)*30
end})

add("surface", "hourglass", {nu = 32, nv = 20, f = function(u, v, t)
	local y = v*2 - 1
	local a = u*TAU + y*(1.2 + math.sin(t)*1.1)
	local d = 45 + y*y*115
	return math.cos(a)*d, y*165, math.sin(a)*d
end})

add("surface", "seashell", {nu = 60, nv = 14, zoom = 1.05, tilt = -0.3, f = function(u, v, t)
	local a, b = u*TAU*3, v*TAU + t
	local g = 0.12 + u*u*0.9
	local d = (1 + math.cos(b)*0.75)*95*g
	return math.cos(a)*d, math.sin(b)*75*g - 150*g + 80, math.sin(a)*d
end})

add("surface", "flying carpet", {nu = 24, nv = 18, tilt = 0.5, f = function(u, v, t)
	local x, z = (u-0.5)*430, (v-0.5)*300
	return x, math.sin(u*7 + t*3)*24 + math.sin(v*6 - t*2.2)*24, z
end})

add("surface", "saddle", {nu = 22, nv = 22, f = function(u, v, t)
	local x, z = u*2 - 1, v*2 - 1
	return x*170, (x*x - z*z)*110*math.sin(t*1.1), z*170
end})

add("surface", "spring coil", {nu = 110, nv = 8, tilt = 0.2, f = function(u, v, t)
	local a, b = u*TAU*6, v*TAU
	local d = 95 + math.cos(b)*24
	return math.cos(a + t)*d, (u-0.5)*(300 + math.sin(t*2.4)*110) + math.sin(b)*24, math.sin(a + t)*d
end})

add("surface", "trefoil tube", {nu = 90, nv = 9, f = function(u, v, t)
	local a, b = u*TAU, v*TAU + t*1.5
	local x = (math.sin(a) + 2*math.sin(2*a))*55
	local y = (math.cos(a) - 2*math.cos(2*a))*55
	local z = -math.sin(3*a)*70
	return x + math.cos(b)*math.cos(a)*22, y - math.cos(b)*math.sin(a)*22, z + math.sin(b)*26
end})

add("surface", "pinched supershape", {nu = 40, nv = 22, f = function(u, v, t)
	local a, b = u*TAU - math.pi, v*math.pi - math.pi/2
	local m = 4 + math.floor(frac(t*0.12)*1)*2
	local function r(th)
		return (math.abs(math.cos(m*th/4))^(1.6 + math.sin(t)) + math.abs(math.sin(m*th/4))^(1.6 + math.sin(t)))^-0.7
	end
	local ra, rb = r(a), r(b)
	return ra*math.cos(a)*rb*math.cos(b)*145, rb*math.sin(b)*145, ra*math.sin(a)*rb*math.cos(b)*145
end})

add("surface", "wobbling jelly", {nu = 30, nv = 18, f = function(u, v, t)
	local a, b = u*TAU, v*math.pi
	local x, y, z = math.sin(b)*math.cos(a), math.cos(b), math.sin(b)*math.sin(a)
	local d = 130 + noise(x*1.6 + t*0.8, y*1.6, z*1.6)*65
	return x*d, y*d, z*d
end})

add("surface", "ripple disc", {nu = 40, nv = 16, tilt = 0.7, f = function(u, v, t)
	local a, d = u*TAU, 8 + v*220
	return math.cos(a)*d, math.sin(d*0.07 - t*4)*28*(1 - v*0.6), math.sin(a)*d
end})

add("surface", "black hole funnel", {nu = 34, nv = 20, tilt = 0.45, f = function(u, v, t)
	local d = 28 + v*v*230
	local a = u*TAU + (1-v)*3 + t*0.7
	return math.cos(a)*d, math.min(170, 5200/d) - 60, math.sin(a)*d
end})

add("surface", "twisted column", {nu = 16, nv = 26, tilt = 0.1, f = function(u, v, t)
	local side = u*4
	local k, p = math.floor(side) % 4, frac(side)*2 - 1
	local x, z = 1, p
	if k == 1 then x, z = -p, 1 elseif k == 2 then x, z = -1, -p elseif k == 3 then x, z = p, -1 end
	local a = (v-0.5)*4*math.sin(t*0.9)
	return (x*math.cos(a) - z*math.sin(a))*75, (v-0.5)*380, (x*math.sin(a) + z*math.cos(a))*75
end})

add("surface", "flower bloom", {nu = 60, nv = 10, tilt = 0.6, f = function(u, v, t)
	local a = u*TAU
	local open = 0.65 + math.sin(t*1.2)*0.35
	local d = v*(130 + math.abs(math.sin(a*3))*90)*open
	return math.cos(a)*d, 70 - v*v*190*(1.2 - open), math.sin(a)*d
end})

add("surface", "cylinder pulse", {nu = 36, nv = 22, tilt = 0.25, f = function(u, v, t)
	local a = u*TAU
	local d = 95 + math.sin(v*14 - t*4)*32
	return math.cos(a)*d, (v-0.5)*370, math.sin(a)*d
end})

add("surface", "helicoid", {nu = 60, nv = 10, tilt = 0.15, f = function(u, v, t)
	local a = u*TAU*2 + t
	local d = (v-0.5)*300
	return math.cos(a)*d, (u-0.5)*340, math.sin(a)*d
end})

add("surface", "catenoid breathing", {nu = 32, nv = 20, f = function(u, v, t)
	local h = (v-0.5)*2.6
	local a = u*TAU
	local c = 0.75 + math.sin(t*1.5)*0.25
	local d = c*(math.exp(h) + math.exp(-h))*0.5*75
	return math.cos(a)*d, h*125, math.sin(a)*d
end})

add("surface", "waving flag", {nu = 30, nv = 14, face = true, tilt = 0, f = function(u, v, t)
	return (u-0.5)*440, (v-0.5)*220 + math.sin(u*6 - t*3)*26*u, math.sin(u*9 - t*5 + v*2)*55*u
end})

add("surface", "egg crate", {nu = 30, nv = 30, tilt = 0.6, f = function(u, v, t)
	local x, z = (u-0.5)*380, (v-0.5)*380
	return x, math.sin(x*0.05 + t*1.3)*math.sin(z*0.05 + t)*55, z
end})

add("surface", "gyro sphere", {nu = 24, nv = 12, f = function(u, v, t)
	local a, b = u*TAU, v*math.pi
	local x, y, z = math.sin(b)*math.cos(a)*140, math.cos(b)*140, math.sin(b)*math.sin(a)*140
	--each band of latitude turns its own way
	local turn = t*1.4*math.sin(v*math.pi*5)
	return x*math.cos(turn) - z*math.sin(turn), y, x*math.sin(turn) + z*math.cos(turn)
end})

add("surface", "butterfly wings", {nu = 70, nv = 9, face = true, tilt = 0, f = function(u, v, t)
	local a = u*TAU
	local d = (math.exp(math.sin(a)) - 2*math.cos(4*a) + math.sin((2*a - math.pi)/24)^5)*v*55
	local flap = math.cos(t*3.5)*0.8
	local x = math.sin(a)*d
	return x*math.cos(flap), -math.cos(a)*d, math.abs(x)*math.sin(flap)
end})

add("surface", "star prism", {nu = 40, nv = 10, tilt = 0.35, f = function(u, v, t)
	local a = u*TAU
	local d = (math.floor(u*40 + 0.5) % 8 < 4 and 165 or 80)
	a = a + (v-0.5)*math.sin(t)*2
	return math.cos(a)*d, (v-0.5)*230, math.sin(a)*d
end})

add("surface", "vortex tunnel", {nu = 24, nv = 24, face = true, tilt = 0, zoom = 1, f = function(u, v, t)
	local z = v*640 - 220
	local a = u*TAU + v*3 + t*0.8
	local d = 120 + math.sin(v*12 - t*3)*30
	return math.cos(a)*d + math.sin(v*4 + t)*50*v, math.sin(a)*d + math.cos(v*3 + t)*40*v, z
end})

----------------------------------------------------------------
-- glowing lines (18)
----------------------------------------------------------------

add("curve", "lissajous cage", {lines = 4, f = function(u, k, t)
	local a = u*TAU
	return math.sin(a*3 + t*0.5 + k)*185, math.sin(a*2 + k*0.8)*115, math.cos(a*5 + k*1.7)*105
end})

add("curve", "spirograph", {lines = 3, segments = 260, face = true, tilt = 0, f = function(u, k, t)
	local a = u*TAU*5
	local inner = 36 + k*11
	local outer = 135
	local m = (outer - inner)/inner
	local pen = 55 + math.sin(t*0.8 + k)*30
	return (outer-inner)*math.cos(a) + pen*math.cos(m*a + t), (outer-inner)*math.sin(a) - pen*math.sin(m*a + t), k*18 - 36
end})

add("curve", "rose curves", {lines = 4, segments = 220, face = true, tilt = 0, f = function(u, k, t)
	local a = u*TAU
	local d = math.cos(a*(k+2))*(90 + k*32)
	return math.cos(a + t*0.3*k)*d, math.sin(a + t*0.3*k)*d, k*22 - 50
end})

add("curve", "orbit rings", {lines = 7, segments = 90, f = function(u, k, t)
	local a = u*TAU
	local x, y, z = math.cos(a)*(65 + k*24), math.sin(a)*(65 + k*24), 0
	return rotate(x, y, z, t*0.5 + k*0.7, t*0.35 + k*1.1, 0)
end})

add("curve", "aurora", {lines = 9, segments = 90, face = true, tilt = 0.15, f = function(u, k, t)
	local x = (u-0.5)*560
	return x, noise(u*3 + k*0.11, t*0.45)*120 - 60 + k*9, k*22 - 100 + math.sin(u*7 + t)*30
end})

add("curve", "oscilloscope", {lines = 6, face = true, tilt = 0, f = function(u, k, t)
	local env = math.sin(u*math.pi)^2
	return (u-0.5)*540, math.sin(u*(14 + k*3) - t*(3 + k*0.7))*env*(40 + k*16), (k-3.5)*34
end})

add("curve", "soundwave terrain", {lines = 16, segments = 80, tilt = 0.5, f = function(u, k, t)
	local x = (u-0.5)*430
	local env = math.exp(-((u-0.5)*4)^2)
	return x, -math.abs(noise(u*9, k*0.6, t*0.7))*env*150 + 50, (k-8.5)*26
end})

add("curve", "maypole", {lines = 10, segments = 80, tilt = 0.15, f = function(u, k, t)
	local a = k*TAU/10 + u*3.4*(k % 2 == 0 and 1 or -1) + t*0.6
	local d = 15 + u*190
	return math.cos(a)*d, (u-0.5)*350, math.sin(a)*d
end})

add("curve", "yarn ball", {lines = 3, segments = 320, f = function(u, k, t)
	local a = u*TAU
	local th, ph = a*(9 + k*2), a*(5 + k) + t*0.3
	local d = 120 + k*16
	return math.sin(th)*math.cos(ph)*d, math.cos(th)*d, math.sin(th)*math.sin(ph)*d
end})

add("curve", "dna ladder", {lines = 16, segments = 24, tilt = 0.12, f = function(u, k, t)
	if k <= 2 then
		local a = u*TAU*3 + t + (k-1)*math.pi
		return (u-0.5)*500, math.sin(a)*95, math.cos(a)*95
	end
	--the rungs between the two strands
	local at = (k-3)/13
	local a = at*TAU*3 + t
	local p = 1 - u*2
	return (at-0.5)*500, math.sin(a)*95*p, math.cos(a)*95*p
end})

add("curve", "lightning", {lines = 5, segments = 40, face = true, tilt = 0, f = function(u, k, t)
	local tick = math.floor(t*7 + k*0.4)
	local env = math.sin(u*math.pi)
	return (u-0.5)*540, (k-3)*55 + noise(u*14, tick*1.7 + k)*70*env, noise(u*11, tick*2.3 + k*5)*70*env
end})

add("curve", "slinky", {segments = 420, tilt = 0.2, f = function(u, k, t)
	local a = u*TAU*22
	local mid = (u-0.5)*TAU
	return (u-0.5)*430 + math.cos(a)*22, math.sin(mid + t*1.6)*70 + math.sin(a)*62, math.cos(a)*62
end})

add("curve", "pendulum harmonics", {lines = 14, segments = 2, face = true, tilt = 0.1, f = function(u, k, t)
	local swing = math.sin(t*(1.6 + k*0.11))*0.75
	local length = 110 + k*16
	return math.sin(swing)*length*u*1.6, -170 + math.cos(swing)*length*u, (k-7)*26
end})

add("curve", "infinity loops", {lines = 6, f = function(u, k, t)
	local a = u*TAU + t*0.4
	local d = 1 + math.sin(a)^2
	local s = 80 + k*24
	return s*1.4*math.cos(a)/d, s*1.4*math.sin(a)*math.cos(a)/d, math.sin(a*2 + k)*40 + (k-3.5)*20
end})

add("curve", "starburst", {lines = 40, segments = 14, f = function(u, k, t)
	local y = 1 - 2*(k-0.5)/40
	local r = math.sqrt(1 - y*y)
	local d = 30 + u*(140 + math.sin(t*2.5 + k*2.1)*70)
	return math.cos(k*GOLD)*r*d, y*d, math.sin(k*GOLD)*r*d
end})

add("curve", "stacked waves", {lines = 12, segments = 70, face = true, tilt = 0.1, f = function(u, k, t)
	return (u-0.5)*520, (k-6.5)*26 + math.sin(u*9 + t*2.4 + k*0.55)*20, math.sin(u*5 - t + k*0.3)*50
end})

add("curve", "cat cradle", {lines = 30, segments = 1, tilt = 0.25, f = function(u, k, t)
	local a = k*TAU/30
	local twist = math.sin(t*0.8)*2.6
	local b = a + twist*u
	return math.cos(b)*150, (u-0.5)*320, math.sin(b)*150
end})

add("curve", "comet knots", {lines = 5, segments = 150, f = function(u, k, t)
	local a = u*TAU
	local p, q = 2, 2*k + 1
	local d = 100 + math.cos(q*a + t)*42
	local x, y, z = math.cos(p*a)*d, math.sin(q*a + t)*42, math.sin(p*a)*d
	return rotate(x, y, z, k*1.25, k*0.6, 0)
end})

----------------------------------------------------------------
-- tumbling solids (14)
----------------------------------------------------------------

add("swarm", "cube wall wave", {n = 112, face = true, tilt = 0.1, f = function(i, n, t)
	local x, y = (i-1) % 14 - 6.5, math.floor((i-1)/14) - 3.5
	local wave = math.sin(math.sqrt(x*x + y*y)*0.9 - t*3)
	return x*34, y*34, wave*40, 11, wave*0.8, wave*0.8
end})

add("swarm", "icosahedron orbit", {n = 16, solid = ICOSA, tilt = 0.55, f = function(i, n, t)
	local a = i*TAU/n + t*0.6
	return math.cos(a)*190, math.sin(a*2 + t)*30, math.sin(a)*190, 17, t + i, t*0.7 + i
end})

add("swarm", "tetra vortex", {n = 70, solid = TETRA, tilt = 0.5, f = function(i, n, t, r)
	local u = frac(i/n + t*0.07)
	local d = 40 + u*220
	local a = i*GOLD + t*(2 - u)
	return math.cos(a)*d, 90 - u*190, math.sin(a)*d, 5 + u*9, a, t*2 + i
end})

add("swarm", "octahedron helix", {n = 40, solid = OCTA, tilt = 0.12, f = function(i, n, t)
	local u = i/n
	local a = u*TAU*4 + t*1.3
	return (u-0.5)*520, math.sin(a)*90, math.cos(a)*90, 10 + math.sin(a)*3, t + i*0.4, a
end})

add("swarm", "cube rain", {n = 60, tilt = 0, f = function(i, n, t, r)
	local y = frac(r[2] + t*(0.12 + r[3]*0.14))*440 - 220
	return (r[1]-0.5)*520, y, (r[3]-0.5)*240, 6 + r[1]*10, t*r[2]*3, t*r[3]*3
end})

add("swarm", "nested cubes", {n = 7, f = function(i, n, t)
	local turn = t*0.5 + i*math.sin(t*0.6)*0.32
	return 0, 0, 0, 12 + i*11, turn, turn*1.3
end})

add("swarm", "crystal cluster", {n = 46, solid = OCTA, f = function(i, n, t, r)
	local x, y, z = ball(i, n)
	local d = 70 + r[1]*100 + math.sin(t*2 + i)*18
	return x*d, y*d, z*d, 7 + r[2]*14, t*0.6 + i, r[3]*TAU
end})

add("swarm", "marching snake", {n = 44, tilt = 0.45, f = function(i, n, t)
	local u = t*1.1 - i*0.085
	return math.sin(u)*195, math.sin(u*2.3)*55, math.sin(u*1.7)*140, 17 - i*0.3, u, u*1.4
end})

add("swarm", "domino circle", {n = 36, tilt = 0.65, f = function(i, n, t)
	local a = i*TAU/n
	local lift = math.max(0, math.sin(a*3 - t*4))
	return math.cos(a)*185, -lift*55, math.sin(a)*185, 9 + lift*11, lift*math.pi/2, -a
end})

add("swarm", "rubiks breathing", {n = 27, f = function(i, n, t)
	local j = i-1
	local x, y, z = j % 3 - 1, math.floor(j/3) % 3 - 1, math.floor(j/9) - 1
	local gap = 62 + math.max(0, math.sin(t*1.6))*48
	--one slice at a time gets a quarter turn
	local angle = 0
	if y == math.floor(t*0.5) % 3 - 1 then
		local p = math.min(1, frac(t*0.5)*1.6)
		angle = p*p*(3 - 2*p)*math.pi/2
	end
	return (x*math.cos(angle) - z*math.sin(angle))*gap, y*gap, (x*math.sin(angle) + z*math.cos(angle))*gap, 24, 0, -angle
end})

add("swarm", "asteroid belt", {n = 90, solid = ICOSA, tilt = 0.4, f = function(i, n, t, r)
	if i == 1 then
		return 0, 0, 0, 42, t*0.3, t*0.2
	end
	local d = 140 + r[1]*100
	local a = r[2]*TAU + t*60/d
	return math.cos(a)*d, (r[3]-0.5)*36, math.sin(a)*d, 3 + r[3]*6, t*r[1]*4, t*r[2]*4
end})

add("swarm", "skyline bounce", {n = 48, tilt = 0.4, f = function(i, n, t, r)
	local x, z = (i-1) % 12 - 5.5, math.floor((i-1)/12) - 1.5
	local y = -math.abs(math.sin(t*2.6 + x*0.5 + z*0.9))*110 + 80
	return x*40, y, z*60, 13, 0, math.sin(t + i)*0.4
end})

add("swarm", "pyramid stack", {n = 55, solid = TETRA, tilt = 0.25, f = function(i, n, t)
	local layer, first = 0, 1
	while i >= first + (layer+1)^2 and layer < 4 do
		first = first + (layer+1)^2
		layer = layer + 1
	end
	local side = layer+1
	local k = i - first
	local float = math.sin(t*2 - layer*0.9)*12
	return (k % side - layer/2)*48, layer*52 - 100 + float, (math.floor(k/side) - layer/2)*48, 14, t*0.8, t*1.1
end})

add("swarm", "gyroscope beads", {n = 54, solid = OCTA, f = function(i, n, t)
	local ring = i % 3
	local a = math.floor((i-1)/3)*TAU/18 + t*(0.8 + ring*0.35)
	local d = 100 + ring*48
	local x, y, z = math.cos(a)*d, math.sin(a)*d, 0
	if ring == 1 then x, y, z = x, 0, y elseif ring == 2 then x, y, z = 0, x, y end
	x, y, z = rotate(x, y, z, t*0.4, t*0.3, 0)
	return x, y, z, 9, t + i, t
end})

----------------------------------------------------------------
-- polygons (10)
----------------------------------------------------------------

add("rings", "gyroscope", {n = 8, sides = 48, f = function(i, n, t)
	return 0, 0, 0, 45 + i*22, 0, i % 2 == 0
end})

add("rings", "star tunnel", {n = 20, sides = 10, star = 0.45, face = true, tilt = 0, zoom = 1, f = function(i, n, t)
	local u = frac(i/n - t*0.12)
	return 0, 0, u*700 - 220, 150, t*0.6 + u*3, false
end})

add("rings", "square twist", {n = 22, sides = 4, face = true, tilt = 0, f = function(i, n, t)
	return 0, 0, (i - n/2)*8, i*14, math.pi/4 + math.sin(t*0.9 - i*0.17)*1.3, false
end})

add("rings", "hexagon floor", {n = 70, sides = 6, tilt = 0.7, f = function(i, n, t)
	local x, z = (i-1) % 10, math.floor((i-1)/10)
	local px = (x - 4.5)*44 + (z % 2)*22
	local pz = (z - 3)*39
	local y = math.sin(math.sqrt(px*px + pz*pz)*0.035 - t*3)*32 + 30
	return px, y, pz, 21, 0, true
end})

add("rings", "triangle kaleidoscope", {n = 24, sides = 3, face = true, tilt = 0, f = function(i, n, t)
	local a = i*TAU/12 + t*0.35*(i > 12 and -1 or 1)
	local d = i > 12 and 170 or 80
	return math.cos(a)*d, math.sin(a)*d, i > 12 and 30 or -20, 55 + math.sin(t*2 + i)*18, a*2 + t, false
end})

add("rings", "stacked halos", {n = 18, sides = 40, tilt = 0.3, f = function(i, n, t)
	local v = i/n - 0.5
	return math.sin(t*1.7 + i*0.45)*75, v*370, math.cos(t*1.3 + i*0.45)*55, 60 + math.sin(t*2 - i*0.6)*35, 0, true
end})

add("rings", "bubble rings", {n = 45, sides = 20, tilt = 0, f = function(i, n, t)
	local u = frac(i*0.618 + t*0.1)
	return noise(i*1.9, 1)*270, 200 - u*400, noise(i*2.7, 5)*160, 6 + frac(i*0.37)*24, 0, false
end})

add("rings", "radar pings", {n = 24, sides = 32, tilt = 0.65, f = function(i, n, t)
	local source = i % 4
	local u = frac(math.floor((i-1)/4)/6 + t*0.3 + source*0.13)
	return (source % 2 - 0.5)*260, 30, (math.floor(source/2) - 0.5)*220, u*140, 0, true
end})

add("rings", "polygon morph stack", {n = 16, sides = 5, face = true, tilt = 0.1, f = function(i, n, t)
	local breathe = math.sin(t*1.4 + i*0.4)
	return 0, 0, (i - n/2)*22, 70 + i*8 + breathe*26, t*0.5*(i % 2 == 0 and 1 or -1) + i*0.2, false
end})

add("rings", "compass flower", {n = 18, sides = 4, star = 0.3, f = function(i, n, t)
	local x, y, z = ball(i, n)
	return x*170, y*170, z*170, 62, t*1.5 + i, i % 2 == 0
end})

----------------------------------------------------------------
-- the generator
----------------------------------------------------------------

local function newscene(name)
	local kind = name or kindnames[rng:random(#kindnames)]
	local hue = rng:random()
	local hue2 = hue + random(0.12, 0.4)*randomsign()
	local s = {
		kind = kind,
		color1 = hsv(hue, 0.75, 1),
		color2 = hsv(hue2, 0.7, 1),
		accent = hsv(hue2 + 0.08, 0.3, 1),
		top = hsv(hue, 0.8, 0.09),
		bottom = hsv(hue2, 0.75, 0.24),
		ground = hsv(hue, 0.8, 0.07),
		roll = random(-0.12, 0.12),
	}
	kinds[kind].new(s)
	return s
end

--a disc that fades out from its centre to its edge
local function softdisc(inner)
	local segments = 40
	local vertices = {{0, 0, 0, 0, 1, 1, 1, 1}}
	local function ring(radius, alpha)
		for i = 0, segments do
			local a = i/segments*2*math.pi
			table.insert(vertices, {math.cos(a)*radius, math.sin(a)*radius, 0, 0, 1, 1, 1, alpha})
		end
	end
	ring(inner, 0.85)
	ring(1, 0)
	local map = {}
	for i = 0, segments-1 do
		local a, b = 2+i, 3+i
		local c, d = a+segments+1, b+segments+1
		for _, v in ipairs({1, a, b, a, c, d, a, d, b}) do
			table.insert(map, v)
		end
	end
	local mesh = love.graphics.newMesh(vertices, "triangles", "static")
	mesh:setVertexMap(map)
	return mesh
end

--seed and name are optional: without them the scene is a fresh random one
function intromotion.load(seed, name)
	rng = love.math.newRandomGenerator(seed or (os.time() + math.floor(love.timer.getTime()*1000)))
	clock = 0
	scene = newscene(name)

	gradientmesh = love.graphics.newMesh({
		{0, 0, 0, 0, 1, 1, 1, 1}, {W, 0, 0, 0, 1, 1, 1, 1},
		{W, H, 0, 0, 1, 1, 1, 0}, {0, H, 0, 0, 1, 1, 1, 0},
	}, "fan", "static")
	glowmesh = softdisc(0.25)

	bokeh = {}
	for i = 1, 36 do
		bokeh[i] = {x = random(-320, 320), y = random(-190, 190), z = random(0, 520), size = random(2, 7), mix = rng:random()}
	end
end

function intromotion.unload()
	scene, bokeh = nil, nil
	gradientmesh, glowmesh = nil, nil
	canvas, blurred = nil, nil
end

--Intro texts are liquid glass via liquidglasstext.lua: letters go into a mask, blur into blobs, then get a
--lit rim and a wavy displacement. Scenery and a blurred backdrop colour the letters from what's behind them.

local function newcanvases()
	local w, h = W*scale, H*scale
	canvas = love.graphics.newCanvas(w, h)
	canvas:setFilter("linear", "linear")
	blurred = {}
	--halved until it's 50 pixels wide or less, so every pixel of the last one is an average of its surroundings
	while w > 50 do
		w, h = math.floor(w/2), math.floor(h/2)
		local small = love.graphics.newCanvas(w, h)
		small:setFilter("linear", "linear")
		table.insert(blurred, small)
	end
end

--draws one line of text as liquid glass over this frame's scene. y: the line's middle (game pixels), size: its text
--scale, alpha 0-1, and print draws its letters, in red 255 with green as each letter's own opacity
function intromotion.glasstext(y, size, alpha, print)
	if not (scene and blurred and canvas) or alpha <= 0 then
		return
	end
	local c = scene.color1
	local high, low = math.max(c[1], c[2], c[3]), math.min(c[1], c[2], c[3])
	local fallback = {(c[1]-low)/(high-low), (c[2]-low)/(high-low), (c[3]-low)/(high-low)}
	liquidglasstext.glasstext(y, size, alpha, print, canvas, blurred[#blurred], fallback, clock)
end

function intromotion.update(dt)
	if not scene then
		return
	end
	dt = math.min(dt, 1/20) --a slow first frame shouldn't make the scene jump
	if accessibility_reducemotion() then
		dt = dt*REDUCED_SPEED
	end
	clock = clock + dt
end

--the background colours: the bottom one, with the top one fading down over it
local function drawbackdrop()
	setcolor(scene.bottom, 1)
	love.graphics.rectangle("fill", 0, 0, W, H)
	setcolor(scene.top, 1)
	love.graphics.draw(gradientmesh)
end

--alpha 0-1
function intromotion.draw(alpha)
	if not scene or alpha <= 0 then
		return
	end
	if not canvas or canvas:getWidth() ~= W*scale then
		newcanvases()
	end

	--the scene goes on its own canvas first, so the texts can be coloured from it
	love.graphics.push("all")
	love.graphics.setCanvas(canvas)
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.scale(scale, scale)
	love.graphics.setLineStyle("smooth")
	love.graphics.setLineJoin("none")

	drawbackdrop()
	love.graphics.setLineWidth(0.8)
	kinds[scene.kind].draw(scene, clock, 1)
	love.graphics.setBlendMode("alpha")

	--soft specks of light floating past, all the way through
	love.graphics.setBlendMode("add")
	for _, b in ipairs(bokeh) do
		local z = (b.z - clock*45) % 520 + 50
		local x, y, k = project(b.x, b.y, z)
		drawglow(x, y, b.size*k, b.size*k, mix(scene.color1, scene.color2, b.mix), depthfade(z, 570)*0.35)
	end
	love.graphics.pop()

	--a blurred copy of it for the texts' colours
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setColor(255, 255, 255, 255)
	love.graphics.setBlendMode("replace", "premultiplied")
	local source = canvas
	for _, small in ipairs(blurred) do
		love.graphics.setCanvas(small)
		love.graphics.draw(source, 0, 0, 0, small:getWidth()/source:getWidth(), small:getHeight()/source:getHeight())
		source = small
	end
	love.graphics.pop()

	love.graphics.push("all")
	love.graphics.setColor(255, 255, 255, 255)
	love.graphics.setBlendMode("alpha", "premultiplied")
	love.graphics.draw(canvas, 0, 0)
	love.graphics.setBlendMode("alpha")
	love.graphics.scale(scale, scale)

	--darker behind the two lines of text, so they stay easy to read
	love.graphics.setColor(0, 0, 0, 215)
	love.graphics.draw(glowmesh, CX, 138, 0, 270, 100)

	--up from black at the start, and gone with the text at the end
	local shown = math.min(alpha, ease(clock/FADEIN))
	if shown < 1 then
		love.graphics.setColor(0, 0, 0, 255*(1-shown))
		love.graphics.rectangle("fill", 0, 0, W, H)
	end
	love.graphics.pop()
end