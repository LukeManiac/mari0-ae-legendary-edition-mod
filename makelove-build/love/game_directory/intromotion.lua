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

local sin, cos, abs, floor, max, min, sqrt, pi = math.sin, math.cos, math.abs, math.floor, math.max, math.min, math.sqrt, math.pi
local lg = love.graphics

local rng
local scene
local clock
local bokeh
local gradientmesh, glowmesh
local canvas --the scene without the darkening behind the texts
local blurred --ever smaller copies of canvas; the last one is what the texts take their colour from
local mask, across, field --the letters, blurred one way, then both ways

local function random(a, b)
	return a + (b-a)*rng:random()
end

local function randomsign()
	return rng:random() < 0.5 and -1 or 1
end

local function ease(p)
	p = max(0, min(1, p))
	return p*p*(3-2*p)
end

--h in turns, s and v 0-1, returns {r, g, b} 0-255
local function hsv(h, s, v)
	h = (h % 1)*6
	local i = floor(h)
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
	lg.setColor(min(255, c[1]*shade), min(255, c[2]*shade), min(255, c[3]*shade), 255*max(0, min(1, alpha)))
end

----------------------------------------------------------------
-- 3D helpers
----------------------------------------------------------------

--yaw around y, then pitch around x, then roll around z
local function rotate(x, y, z, yaw, pitch, roll)
	local c, s = cos(yaw), sin(yaw)
	x, z = x*c + z*s, z*c - x*s
	c, s = cos(pitch), sin(pitch)
	y, z = y*c - z*s, y*s + z*c
	c, s = cos(roll), sin(roll)
	return x*c - y*s, x*s + y*c, z
end

local function project(x, y, z)
	local k = FOCAL/z
	return CX + x*k, CY + y*k, k
end

--fades things out as they get close to the camera or far away from it
local function depthfade(z, far)
	return max(0, min(1, (z-NEAR)/60))*max(0, min(1, (far-z)/(far*0.4)))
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
			for i = 1, floor(#face/2) do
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
		return sqrt((a[1]-b[1])^2 + (a[2]-b[2])^2 + (a[3]-b[3])^2)
	end
	local edge = math.huge
	for i = 1, #verts do
		for j = i+1, #verts do
			edge = min(edge, dist(i, j))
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

local PHI = (1+sqrt(5))/2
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
			local length = sqrt(nx*nx + ny*ny + nz*nz)
			local lit = max(0, (nx*LIGHT[1] + ny*LIGHT[2] + nz*LIGHT[3])/length)
			local polygon = {}
			for _, i in ipairs(face) do
				local sx, sy = project(points[i][1], points[i][2], points[i][3])
				table.insert(polygon, sx)
				table.insert(polygon, sy)
			end
			setcolor(color, alpha, 0.3 + 0.8*lit)
			lg.polygon("fill", polygon)
			setcolor(edgecolor, alpha*0.8)
			lg.polygon("line", polygon)
		end
	end
end

local function drawglow(x, y, rx, ry, color, alpha)
	setcolor(color, alpha)
	lg.draw(glowmesh, x, y, 0, rx, ry)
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
				yaw = random(0, 2*pi), pitch = random(0, 2*pi),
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
		local first = floor(travelled/spacing)
		local nextring
		for i = count, 1, -1 do
			local z = i*spacing - offset + NEAR
			local id = first + i --stays with its ring as the ring comes closer
			local bendx = sin(id*0.21)*s.bend*min(1, z/400)
			local bendy = cos(id*0.17)*s.bend*min(1, z/400)
			local turn = id*s.twist + t*s.roll
			local ring = {}
			for k = 0, s.sides-1 do
				local a = turn + k*2*pi/s.sides
				local sx, sy = project(cos(a)*s.radius + bendx, sin(a)*s.radius + bendy, z)
				ring[#ring+1] = sx
				ring[#ring+1] = sy
			end
			local fade = depthfade(z, count*spacing)*alpha
			local color = id % 4 == 0 and s.accent or mix(s.color1, s.color2, (sin(id*0.45)+1)/2)
			lg.setLineWidth(max(0.6, min(5, 150/z)))
			setcolor(color, fade)
			lg.polygon("line", ring)
			if nextring and s.sides <= 8 then
				lg.setLineWidth(0.6)
				setcolor(color, fade*0.45)
				for k = 1, #ring, 2 do
					lg.line(ring[k], ring[k+1], nextring[k], nextring[k+1])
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
				phase = random(0, 2*pi), speed = random(0.4, 1.2), size = random(0.8, 2),
			}
		end
		s.spin = random(0.15, 0.4)*randomsign()
	end,
	draw = function(s, t, alpha)
		local moved = {}
		for i, p in ipairs(s.points) do
			local x = p.x + sin(t*p.speed + p.phase)*22
			local y = p.y + cos(t*p.speed*0.8 + p.phase)*22
			local z = p.z + sin(t*p.speed*0.6 + p.phase*2)*22
			x, y, z = rotate(x, y, z, t*s.spin, sin(t*0.4)*0.25, t*s.roll)
			z = z + 360 - min(120, t*30) --a slow push in
			local sx, sy, k = project(x, y, z)
			moved[i] = {x, y, z, sx, sy, k, p.size}
		end
		local reach = 90
		lg.setLineWidth(0.6)
		for i = 1, #moved do
			local a = moved[i]
			for j = i+1, #moved do
				local b = moved[j]
				local dx, dy, dz = a[1]-b[1], a[2]-b[2], a[3]-b[3]
				local d = dx*dx + dy*dy + dz*dz
				if d < reach*reach then
					local near = 1 - sqrt(d)/reach
					local fade = depthfade((a[3]+b[3])/2, 700)
					setcolor(s.color1, alpha*near*fade)
					lg.line(a[4], a[5], b[4], b[5])
				end
			end
		end
		for _, p in ipairs(moved) do
			if p[3] > NEAR then
				local fade = depthfade(p[3], 700)*alpha
				drawglow(p[4], p[5], p[7]*p[6]*6, p[7]*p[6]*6, s.color2, fade*0.5)
				setcolor(s.accent, fade)
				lg.circle("fill", p[4], p[5], p[7]*p[6])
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
		local first = floor(travelled/cellz)

		drawglow(CX, CY, 130, 90, s.color2, alpha*0.8)
		setcolor(s.accent, alpha*0.85)
		lg.circle("fill", CX, CY - 8, 30, 40)

		for side = s.ceiling and -1 or 1, 1, 2 do
			local farther
			for j = rows, 1, -1 do
				local z = j*cellz - offset + NEAR
				local row = {}
				for i = 0, cols do
					local x = (i - cols/2)*cellx
					local valley = max(0, min(1, (math.abs(x)-40)/160)) --a clear way down the middle
					local n = love.math.noise(i*0.27 + s.offsetx, (first+j)*0.27 + s.offsety)
					local sx, sy = project(x, side*(75 - n*n*s.height*valley*1.8), z)
					row[#row+1] = sx
					row[#row+1] = sy
				end
				local fade = max(0, min(1, (rows*cellz - z)/(rows*cellz*0.35)))*alpha
				if farther then
					--solid ground hides what's behind the hills
					setcolor(s.ground, fade*0.9)
					for i = 1, #row-3, 2 do
						lg.polygon("fill", row[i], row[i+1], row[i+2], row[i+3], farther[i+2], farther[i+3])
						lg.polygon("fill", row[i], row[i+1], farther[i+2], farther[i+3], farther[i], farther[i+1])
					end
					lg.setLineWidth(0.6)
					setcolor(s.color1, fade*0.6)
					for i = 1, #row, 2 do
						lg.line(row[i], row[i+1], farther[i], farther[i+1])
					end
				end
				lg.setLineWidth(0.9)
				setcolor(mix(s.color1, s.color2, j/rows), fade)
				lg.line(row)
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
				local d = sqrt((gx-s.sourcex)^2 + (gz-s.sourcez)^2)
				local rise = (sin(d*0.9 - t*s.wave)+1)/2
				local x, y, z = rotate(gx*spacing, 0, gz*spacing, yaw, 0, 0)
				table.insert(columns, {x = x, z = z, rise = rise})
			end
		end
		table.sort(columns, function(a, b) return a.z > b.z end) --far ones first
		local cp, sp = cos(s.pitch), sin(s.pitch)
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
				px = random(0, 2*pi), py = random(0, 2*pi), pz = random(0, 2*pi),
				width = random(5, 13), speed = random(0.9, 1.7),
				color = mix(s.color1, s.color2, rng:random()),
			}
		end
		s.spin = random(0.2, 0.5)*randomsign()
	end,
	draw = function(s, t, alpha)
		local segments = 48
		lg.setBlendMode("add")
		for _, r in ipairs(s.items) do
			local last
			for k = 0, segments do
				local u = t*r.speed - k*0.045
				local x, y, z = rotate(sin(u*r.fx + r.px)*r.ax, sin(u*r.fy + r.py)*r.ay, sin(u*r.fz + r.pz)*r.az,
					t*s.spin, 0.2, t*s.roll)
				local sx, sy, scalez = project(x, y, z + 340)
				if last then
					local dx, dy = sx - last.sx, sy - last.sy
					local length = sqrt(dx*dx + dy*dy)
					if length > 0.001 then
						--the ribbon's width flips over as it goes, so it looks like it twists
						local w = r.width*scalez*(1 - k/segments)*(0.25 + 0.75*abs(sin(u*2.3)))
						local ox, oy = -dy/length*w, dx/length*w
						local lastox, lastoy = last.ox or ox, last.oy or oy
						setcolor(r.color, alpha*(1 - k/segments)*0.8, 0.6 + 0.4*abs(sin(u*2.3)))
						lg.polygon("fill", last.sx+lastox, last.sy+lastoy, sx+ox, sy+oy, sx-ox, sy-oy)
						lg.polygon("fill", last.sx+lastox, last.sy+lastoy, sx-ox, sy-oy, last.sx-lastox, last.sy-lastoy)
						last = {sx = sx, sy = sy, ox = ox, oy = oy}
					end
				else
					drawglow(sx, sy, 16*scalez, 16*scalez, r.color, alpha*0.8)
					last = {sx = sx, sy = sy}
				end
			end
		end
		lg.setBlendMode("alpha")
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

local TAU = 2*pi
local GOLD = 2.39996323 --the golden angle
local DIST, FAR = 340, 800
local TETRA, OCTA, ICOSA = SOLIDS[2], SOLIDS[3], SOLIDS[4]

local function frac(x)
	return x - floor(x)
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
	local yaw = opt.face and sin(t*0.7)*0.45 or t*s.spin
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
	lg.setLineWidth(0.6)
	for i = 1, n do
		local x, y, z = cam(opt.f(i, n, t*s.pace, s.r[i]))
		if z > NEAR then
			local sx, sy, k = project(x, y, z)
			local fade = depthfade(z, FAR)*alpha
			local color = mix(s.color1, s.color2, i/n)
			if opt.link and lastx then
				setcolor(color, fade*0.35)
				lg.line(lastx, lasty, sx, sy)
			end
			local radius = size*k
			if i % 7 == 0 then
				drawglow(sx, sy, radius*5, radius*5, color, fade*0.55)
			end
			setcolor(color, fade)
			lg.circle("fill", sx, sy, radius, 8)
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
	lg.setLineWidth(0.7)
	local function join(a, b, color, strength)
		if a and b then
			setcolor(color, alpha*strength*(a[3] + b[3])/2)
			lg.line(a[1], a[2], b[1], b[2])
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
	lg.setBlendMode("add")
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
				local pulse = max(0, 1 - frac(head - u)*5)
				if lastx then
					lg.setLineWidth(0.8 + pulse*1.8)
					setcolor(color, alpha*min(fade, lastfade)*(0.4 + pulse*0.6))
					lg.line(lastx, lasty, sx, sy)
				end
				if i == floor(head*segments) then
					drawglow(sx, sy, 11, 11, color, alpha*fade*0.8)
				end
				lastx, lasty, lastfade = sx, sy, fade
			else
				lastx = nil
			end
		end
	end
	lg.setBlendMode("alpha")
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
	lg.setLineWidth(0.6)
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
	lg.setBlendMode("add")
	for i = 1, n do
		local cx, cy, cz, radius, angle, flat = opt.f(i, n, t*s.pace)
		local polygon, fade = {}, 1
		for k = 0, sides-1 do
			local a = angle + k*TAU/sides
			--a star's every other corner is pulled in
			local reach = (opt.star and k % 2 == 1) and radius*opt.star or radius
			local dx, dy, dz = cos(a)*reach, sin(a)*reach, 0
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
			fade = min(fade, depthfade(z, FAR))
		end
		if polygon then
			lg.setLineWidth(0.9)
			setcolor(mix(s.color1, s.color2, i/n), alpha*fade*0.85)
			lg.polygon("line", polygon)
		end
	end
	lg.setBlendMode("alpha")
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
	local r = sqrt(1 - y*y)
	return cos(i*GOLD)*r, y, sin(i*GOLD)*r
end

add("cloud", "breathing globe", {n = 420, f = function(i, n, t)
	local x, y, z = ball(i, n)
	local r = 130 + sin(t*2.2 + y*5)*14
	return x*r, y*r, z*r
end})

add("cloud", "spiky globe", {n = 500, f = function(i, n, t)
	local x, y, z = ball(i, n)
	local r = 105 + max(0, noise(x*2.5 + t*0.6, y*2.5, z*2.5))*110
	return x*r, y*r, z*r
end})

add("cloud", "spiral galaxy", {n = 600, tilt = 0.85, size = 1.5, f = function(i, n, t, r)
	local d = r[1]^0.7*230
	local a = (i % 3)*TAU/3 + d*0.028 + t*(0.9 - d/400) + (r[2]-0.5)*0.7
	return cos(a)*d, (r[3]-0.5)*26*(1 - d/240), sin(a)*d
end})

add("cloud", "double helix", {n = 260, tilt = 0.1, size = 2.6, f = function(i, n, t)
	local half = floor(n/2)
	local u = ((i-1) % half)/half
	local a = u*TAU*4 + t*1.6 + (i > half and pi or 0)
	return (u-0.5)*520, sin(a)*75, cos(a)*75
end})

add("cloud", "warp speed", {n = 420, face = true, tilt = 0, f = function(i, n, t, r)
	local a, d = r[1]*TAU, 25 + r[2]*260
	return cos(a)*d, sin(a)*d, 420 - frac(r[3] + t*0.55)*660
end})

add("cloud", "snowfall", {n = 380, tilt = 0, f = function(i, n, t, r)
	local y = frac(r[2] + t*0.09*(0.6 + r[3]))*400 - 200
	return (r[1]-0.5)*520 + sin(t + r[3]*TAU)*18, y, (r[3]-0.5)*300
end})

add("cloud", "rising embers", {n = 320, tilt = 0, size = 1.7, f = function(i, n, t, r)
	local u = frac(r[1] + t*(0.12 + r[2]*0.18))
	return (r[3]-0.5)*440*(0.4 + u*0.6) + noise(i*0.3, t*0.7)*45, 200 - u*400, noise(i*0.7, t*0.5)*120
end})

add("cloud", "fountain", {n = 450, tilt = 0.3, size = 2.4, f = function(i, n, t, r)
	local u = frac(r[1] + t*0.45)
	local a, v = r[2]*TAU, 80 + r[3]*220
	return cos(a)*v*u, 170 - 880*u + 820*u*u, sin(a)*v*u
end})

add("cloud", "whirlpool", {n = 500, tilt = 0.75, size = 1.7, f = function(i, n, t, r)
	local u = frac(r[1] + t*0.13)
	local d = 250*(1-u) + 8
	local a = r[2]*TAU + u*9 + t*0.8
	return cos(a)*d, u*u*170 - 50, sin(a)*d
end})

add("cloud", "twister", {n = 480, tilt = -0.1, size = 1.8, f = function(i, n, t, r)
	local h = frac(r[1] + t*0.11)
	local d = 18 + h*h*150 + r[3]*16
	local a = r[2]*TAU + t*(4 - h*2.5)
	return cos(a)*d + sin(h*5 + t)*28, 180 - h*360, sin(a)*d
end})

add("cloud", "atom", {n = 270, size = 3.2, f = function(i, n, t)
	local orbit = i % 3
	local a = (i/n)*TAU*3 + t*(1.4 + orbit*0.4)
	local x, y, z = cos(a)*170, sin(a)*55, 0
	return rotate(x, y, z, 0, 0, orbit*pi/3)
end})

add("cloud", "planet rings", {n = 650, tilt = 0.45, size = 1.4, f = function(i, n, t, r)
	if i <= 260 then
		local x, y, z = ball(i, 260)
		return x*78, y*78, z*78
	end
	local d = 120 + r[1]*110
	local a = r[2]*TAU + t*70/d
	return cos(a)*d, (r[3]-0.5)*3, sin(a)*d
end})

add("cloud", "wave field", {n = 576, tilt = 0.55, size = 1.8, f = function(i, n, t)
	local x, z = (i-1) % 24, floor((i-1)/24)
	return (x-11.5)*22, sin(x*0.55 + t*2.4)*22 + cos(z*0.7 + t*1.7)*22 + 40, (z-11.5)*22
end})

add("cloud", "rain ripples", {n = 576, tilt = 0.65, size = 1.8, f = function(i, n, t)
	local x, z = ((i-1) % 24 - 11.5)*22, (floor((i-1)/24) - 11.5)*22
	local y = 0
	for drop = 0, 2 do
		local age = frac(t*0.4 + drop/3)
		local seed = floor(t*0.4 + drop/3) + drop*17
		local d = sqrt((x - noise(seed*0.71, 3)*200)^2 + (z - noise(seed*0.37, 9)*200)^2)
		local off = d - age*260
		if abs(off) < 35 then
			y = y - cos(off/35*pi/2)*40*(1-age)
		end
	end
	return x, y + 40, z
end})

add("cloud", "cube lattice", {n = 343, size = 2.2, f = function(i, n, t)
	local j = i-1
	local x, y, z = j % 7 - 3, floor(j/7) % 7 - 3, floor(j/49) - 3
	local push = 36 + sin(t*1.8 - (abs(x) + abs(y) + abs(z))*0.7)*12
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
	local p = path[(i*3 + floor(t*90)) % #path + 1]
	return p[1], p[2], p[3]
end})

add("cloud", "firework bursts", {n = 480, tilt = 0, size = 1.8, face = true, f = function(i, n, t, r)
	local burst = i % 4
	local age = frac(t*0.55 + burst*0.27)
	local seed = floor(t*0.55 + burst*0.27) + burst*31
	local x, y, z = ball(floor((i-1)/4) + 1, n/4)
	local d = (1 - (1-age)^3)*(75 + r[1]*25)
	return noise(seed*0.53, 1)*230 + x*d, noise(seed*0.83, 5)*110 + y*d + age*age*60, z*d
end})

add("cloud", "heartbeat", {n = 420, face = true, tilt = 0, size = 2, f = function(i, n, t, r)
	local a = i/n*TAU*3
	local beat = 1 + max(0, sin(t*5))^8*0.16
	local s = (8.5 + (i % 3)*1.1)*beat
	local x = 16*sin(a)^3
	local y = -(13*cos(a) - 5*cos(2*a) - 2*cos(3*a) - cos(4*a))
	return x*s, y*s, (r[1]-0.5)*40
end})

add("cloud", "torus knot beads", {n = 300, size = 2.8, link = true, f = function(i, n, t)
	local a = i/n*TAU + t*0.25
	local d = 115 + cos(a*7)*50
	return cos(a*3)*d, sin(a*7)*55, sin(a*3)*d
end})

add("cloud", "sunflower", {n = 520, face = true, tilt = 0, f = function(i, n, t)
	local d = sqrt(i/n)*225
	local a = i*GOLD + t*0.35
	return cos(a)*d, sin(a)*d, sin(d*0.06 - t*3)*30
end})

add("cloud", "bubble column", {n = 260, tilt = 0, size = 3, f = function(i, n, t, r)
	local u = frac(r[1] + t*(0.08 + r[3]*0.1))
	local column = (i % 5) - 2
	return column*105 + sin(u*12 + r[2]*TAU)*24, 200 - u*400, (r[2]-0.5)*140
end})

add("cloud", "fireflies", {n = 150, size = 2.4, f = function(i, n, t, r)
	return noise(i*1.3, t*0.25)*270, noise(i*2.1, t*0.25, 4)*170, noise(i*0.9, t*0.25, 8)*170
end})

add("cloud", "exploding cube", {n = 486, size = 1.8, f = function(i, n, t)
	local j = i-1
	local face, k = floor(j/81), j % 81
	local a, b = (k % 9 - 4)*24, (floor(k/9) - 4)*24
	local w = 108*(1 + max(0, sin(t*1.4 - (abs(a) + abs(b))*0.008))*0.55)
	if face % 2 == 1 then w = -w end
	if face < 2 then return w, a, b end
	if face < 4 then return a, w, b end
	return a, b, w
end})

add("cloud", "spiral staircase", {n = 360, tilt = 0.2, size = 2.2, f = function(i, n, t)
	local step = floor((i-1)/6)
	local along = (i-1) % 6
	local u = frac(step/60 + t*0.04)
	local a = u*TAU*3.5
	local d = 40 + along*24
	return cos(a)*d, 190 - u*380, sin(a)*d
end})

add("cloud", "comet shower", {n = 360, tilt = 0, face = true, f = function(i, n, t, r)
	local comet = (i-1) % 12
	local tail = floor((i-1)/12)/30
	local u = frac(comet*0.618 + t*0.28) - tail*0.16
	local lane = frac(comet*0.377)*520 - 260
	return lane + 260 - u*520, u*440 - 220, noise(comet*3.1, 2)*90
end})

add("cloud", "magnet field", {n = 480, size = 1.5, f = function(i, n, t)
	local line = (i-1) % 16
	local u = frac(floor((i-1)/16)/30 + t*0.07)
	local th = 0.06 + u*(pi - 0.12)
	local d = 210*sin(th)^2
	local a = line*TAU/16
	return d*sin(th)*cos(a), -d*cos(th), d*sin(th)*sin(a)
end})

add("cloud", "nebula", {n = 520, size = 2.3, f = function(i, n, t, r)
	local x, y, z = ball(i, n)
	local d = 40 + r[1]*190
	return x*d + noise(x*2, t*0.3)*55, y*d*0.6 + noise(y*2, t*0.3, 3)*55, z*d + noise(z*2, t*0.3, 7)*55
end})

add("cloud", "equaliser dots", {n = 512, tilt = 0.15, size = 2.2, face = true, f = function(i, n, t)
	local column, level = (i-1) % 32, floor((i-1)/32)
	local height = (noise(column*0.33, t*1.8) + 1)/2*16
	if level > height then level = height - frac(level*0.37) end
	return (column-15.5)*16, 130 - level*17, 0
end})

----------------------------------------------------------------
-- wire surfaces (24)
----------------------------------------------------------------

add("surface", "rolling doughnut", {nu = 36, nv = 14, f = function(u, v, t)
	local a, b = u*TAU, v*TAU + t
	local d = 130 + cos(b)*55
	return cos(a)*d, sin(b)*55, sin(a)*d
end})

add("surface", "mobius strip", {nu = 48, nv = 8, tilt = 0.5, f = function(u, v, t)
	local a = u*TAU
	local w = (v-0.5)*110
	local half = a/2 + t*0.9
	local d = 150 + w*cos(half)
	return cos(a)*d, w*sin(half), sin(a)*d
end})

add("surface", "klein bottle", {nu = 40, nv = 18, zoom = 1.05, f = function(u, v, t)
	local a, b = u*TAU, v*TAU + t*0.6
	local d = 4 + cos(a/2)*sin(b) - sin(a/2)*sin(2*b)
	return d*cos(a)*30, (sin(a/2)*sin(b) + cos(a/2)*sin(2*b))*48, d*sin(a)*30
end})

add("surface", "hourglass", {nu = 32, nv = 20, f = function(u, v, t)
	local y = v*2 - 1
	local a = u*TAU + y*(1.2 + sin(t)*1.1)
	local d = 45 + y*y*115
	return cos(a)*d, y*165, sin(a)*d
end})

add("surface", "seashell", {nu = 60, nv = 14, zoom = 1.05, tilt = -0.3, f = function(u, v, t)
	local a, b = u*TAU*3, v*TAU + t
	local g = 0.12 + u*u*0.9
	local d = (1 + cos(b)*0.75)*95*g
	return cos(a)*d, sin(b)*75*g - 150*g + 80, sin(a)*d
end})

add("surface", "flying carpet", {nu = 24, nv = 18, tilt = 0.5, f = function(u, v, t)
	local x, z = (u-0.5)*430, (v-0.5)*300
	return x, sin(u*7 + t*3)*24 + sin(v*6 - t*2.2)*24, z
end})

add("surface", "saddle", {nu = 22, nv = 22, f = function(u, v, t)
	local x, z = u*2 - 1, v*2 - 1
	return x*170, (x*x - z*z)*110*sin(t*1.1), z*170
end})

add("surface", "spring coil", {nu = 110, nv = 8, tilt = 0.2, f = function(u, v, t)
	local a, b = u*TAU*6, v*TAU
	local d = 95 + cos(b)*24
	return cos(a + t)*d, (u-0.5)*(300 + sin(t*2.4)*110) + sin(b)*24, sin(a + t)*d
end})

add("surface", "trefoil tube", {nu = 90, nv = 9, f = function(u, v, t)
	local a, b = u*TAU, v*TAU + t*1.5
	local x = (sin(a) + 2*sin(2*a))*55
	local y = (cos(a) - 2*cos(2*a))*55
	local z = -sin(3*a)*70
	return x + cos(b)*cos(a)*22, y - cos(b)*sin(a)*22, z + sin(b)*26
end})

add("surface", "pinched supershape", {nu = 40, nv = 22, f = function(u, v, t)
	local a, b = u*TAU - pi, v*pi - pi/2
	local m = 4 + floor(frac(t*0.12)*1)*2
	local function r(th)
		return (abs(cos(m*th/4))^(1.6 + sin(t)) + abs(sin(m*th/4))^(1.6 + sin(t)))^-0.7
	end
	local ra, rb = r(a), r(b)
	return ra*cos(a)*rb*cos(b)*145, rb*sin(b)*145, ra*sin(a)*rb*cos(b)*145
end})

add("surface", "wobbling jelly", {nu = 30, nv = 18, f = function(u, v, t)
	local a, b = u*TAU, v*pi
	local x, y, z = sin(b)*cos(a), cos(b), sin(b)*sin(a)
	local d = 130 + noise(x*1.6 + t*0.8, y*1.6, z*1.6)*65
	return x*d, y*d, z*d
end})

add("surface", "ripple disc", {nu = 40, nv = 16, tilt = 0.7, f = function(u, v, t)
	local a, d = u*TAU, 8 + v*220
	return cos(a)*d, sin(d*0.07 - t*4)*28*(1 - v*0.6), sin(a)*d
end})

add("surface", "black hole funnel", {nu = 34, nv = 20, tilt = 0.45, f = function(u, v, t)
	local d = 28 + v*v*230
	local a = u*TAU + (1-v)*3 + t*0.7
	return cos(a)*d, min(170, 5200/d) - 60, sin(a)*d
end})

add("surface", "twisted column", {nu = 16, nv = 26, tilt = 0.1, f = function(u, v, t)
	local side = u*4
	local k, p = floor(side) % 4, frac(side)*2 - 1
	local x, z = 1, p
	if k == 1 then x, z = -p, 1 elseif k == 2 then x, z = -1, -p elseif k == 3 then x, z = p, -1 end
	local a = (v-0.5)*4*sin(t*0.9)
	return (x*cos(a) - z*sin(a))*75, (v-0.5)*380, (x*sin(a) + z*cos(a))*75
end})

add("surface", "flower bloom", {nu = 60, nv = 10, tilt = 0.6, f = function(u, v, t)
	local a = u*TAU
	local open = 0.65 + sin(t*1.2)*0.35
	local d = v*(130 + abs(sin(a*3))*90)*open
	return cos(a)*d, 70 - v*v*190*(1.2 - open), sin(a)*d
end})

add("surface", "cylinder pulse", {nu = 36, nv = 22, tilt = 0.25, f = function(u, v, t)
	local a = u*TAU
	local d = 95 + sin(v*14 - t*4)*32
	return cos(a)*d, (v-0.5)*370, sin(a)*d
end})

add("surface", "helicoid", {nu = 60, nv = 10, tilt = 0.15, f = function(u, v, t)
	local a = u*TAU*2 + t
	local d = (v-0.5)*300
	return cos(a)*d, (u-0.5)*340, sin(a)*d
end})

add("surface", "catenoid breathing", {nu = 32, nv = 20, f = function(u, v, t)
	local h = (v-0.5)*2.6
	local a = u*TAU
	local c = 0.75 + sin(t*1.5)*0.25
	local d = c*(math.exp(h) + math.exp(-h))*0.5*75
	return cos(a)*d, h*125, sin(a)*d
end})

add("surface", "waving flag", {nu = 30, nv = 14, face = true, tilt = 0, f = function(u, v, t)
	return (u-0.5)*440, (v-0.5)*220 + sin(u*6 - t*3)*26*u, sin(u*9 - t*5 + v*2)*55*u
end})

add("surface", "egg crate", {nu = 30, nv = 30, tilt = 0.6, f = function(u, v, t)
	local x, z = (u-0.5)*380, (v-0.5)*380
	return x, sin(x*0.05 + t*1.3)*sin(z*0.05 + t)*55, z
end})

add("surface", "gyro sphere", {nu = 24, nv = 12, f = function(u, v, t)
	local a, b = u*TAU, v*pi
	local x, y, z = sin(b)*cos(a)*140, cos(b)*140, sin(b)*sin(a)*140
	--each band of latitude turns its own way
	local turn = t*1.4*sin(v*pi*5)
	return x*cos(turn) - z*sin(turn), y, x*sin(turn) + z*cos(turn)
end})

add("surface", "butterfly wings", {nu = 70, nv = 9, face = true, tilt = 0, f = function(u, v, t)
	local a = u*TAU
	local d = (math.exp(sin(a)) - 2*cos(4*a) + sin((2*a - pi)/24)^5)*v*55
	local flap = cos(t*3.5)*0.8
	local x = sin(a)*d
	return x*cos(flap), -cos(a)*d, abs(x)*sin(flap)
end})

add("surface", "star prism", {nu = 40, nv = 10, tilt = 0.35, f = function(u, v, t)
	local a = u*TAU
	local d = (floor(u*40 + 0.5) % 8 < 4 and 165 or 80)
	a = a + (v-0.5)*sin(t)*2
	return cos(a)*d, (v-0.5)*230, sin(a)*d
end})

add("surface", "vortex tunnel", {nu = 24, nv = 24, face = true, tilt = 0, zoom = 1, f = function(u, v, t)
	local z = v*640 - 220
	local a = u*TAU + v*3 + t*0.8
	local d = 120 + sin(v*12 - t*3)*30
	return cos(a)*d + sin(v*4 + t)*50*v, sin(a)*d + cos(v*3 + t)*40*v, z
end})

----------------------------------------------------------------
-- glowing lines (18)
----------------------------------------------------------------

add("curve", "lissajous cage", {lines = 4, f = function(u, k, t)
	local a = u*TAU
	return sin(a*3 + t*0.5 + k)*185, sin(a*2 + k*0.8)*115, cos(a*5 + k*1.7)*105
end})

add("curve", "spirograph", {lines = 3, segments = 260, face = true, tilt = 0, f = function(u, k, t)
	local a = u*TAU*5
	local inner = 36 + k*11
	local outer = 135
	local m = (outer - inner)/inner
	local pen = 55 + sin(t*0.8 + k)*30
	return (outer-inner)*cos(a) + pen*cos(m*a + t), (outer-inner)*sin(a) - pen*sin(m*a + t), k*18 - 36
end})

add("curve", "rose curves", {lines = 4, segments = 220, face = true, tilt = 0, f = function(u, k, t)
	local a = u*TAU
	local d = cos(a*(k+2))*(90 + k*32)
	return cos(a + t*0.3*k)*d, sin(a + t*0.3*k)*d, k*22 - 50
end})

add("curve", "orbit rings", {lines = 7, segments = 90, f = function(u, k, t)
	local a = u*TAU
	local x, y, z = cos(a)*(65 + k*24), sin(a)*(65 + k*24), 0
	return rotate(x, y, z, t*0.5 + k*0.7, t*0.35 + k*1.1, 0)
end})

add("curve", "aurora", {lines = 9, segments = 90, face = true, tilt = 0.15, f = function(u, k, t)
	local x = (u-0.5)*560
	return x, noise(u*3 + k*0.11, t*0.45)*120 - 60 + k*9, k*22 - 100 + sin(u*7 + t)*30
end})

add("curve", "oscilloscope", {lines = 6, face = true, tilt = 0, f = function(u, k, t)
	local env = sin(u*pi)^2
	return (u-0.5)*540, sin(u*(14 + k*3) - t*(3 + k*0.7))*env*(40 + k*16), (k-3.5)*34
end})

add("curve", "soundwave terrain", {lines = 16, segments = 80, tilt = 0.5, f = function(u, k, t)
	local x = (u-0.5)*430
	local env = math.exp(-((u-0.5)*4)^2)
	return x, -abs(noise(u*9, k*0.6, t*0.7))*env*150 + 50, (k-8.5)*26
end})

add("curve", "maypole", {lines = 10, segments = 80, tilt = 0.15, f = function(u, k, t)
	local a = k*TAU/10 + u*3.4*(k % 2 == 0 and 1 or -1) + t*0.6
	local d = 15 + u*190
	return cos(a)*d, (u-0.5)*350, sin(a)*d
end})

add("curve", "yarn ball", {lines = 3, segments = 320, f = function(u, k, t)
	local a = u*TAU
	local th, ph = a*(9 + k*2), a*(5 + k) + t*0.3
	local d = 120 + k*16
	return sin(th)*cos(ph)*d, cos(th)*d, sin(th)*sin(ph)*d
end})

add("curve", "dna ladder", {lines = 16, segments = 24, tilt = 0.12, f = function(u, k, t)
	if k <= 2 then
		local a = u*TAU*3 + t + (k-1)*pi
		return (u-0.5)*500, sin(a)*95, cos(a)*95
	end
	--the rungs between the two strands
	local at = (k-3)/13
	local a = at*TAU*3 + t
	local p = 1 - u*2
	return (at-0.5)*500, sin(a)*95*p, cos(a)*95*p
end})

add("curve", "lightning", {lines = 5, segments = 40, face = true, tilt = 0, f = function(u, k, t)
	local tick = floor(t*7 + k*0.4)
	local env = sin(u*pi)
	return (u-0.5)*540, (k-3)*55 + noise(u*14, tick*1.7 + k)*70*env, noise(u*11, tick*2.3 + k*5)*70*env
end})

add("curve", "slinky", {segments = 420, tilt = 0.2, f = function(u, k, t)
	local a = u*TAU*22
	local mid = (u-0.5)*TAU
	return (u-0.5)*430 + cos(a)*22, sin(mid + t*1.6)*70 + sin(a)*62, cos(a)*62
end})

add("curve", "pendulum harmonics", {lines = 14, segments = 2, face = true, tilt = 0.1, f = function(u, k, t)
	local swing = sin(t*(1.6 + k*0.11))*0.75
	local length = 110 + k*16
	return sin(swing)*length*u*1.6, -170 + cos(swing)*length*u, (k-7)*26
end})

add("curve", "infinity loops", {lines = 6, f = function(u, k, t)
	local a = u*TAU + t*0.4
	local d = 1 + sin(a)^2
	local s = 80 + k*24
	return s*1.4*cos(a)/d, s*1.4*sin(a)*cos(a)/d, sin(a*2 + k)*40 + (k-3.5)*20
end})

add("curve", "starburst", {lines = 40, segments = 14, f = function(u, k, t)
	local y = 1 - 2*(k-0.5)/40
	local r = sqrt(1 - y*y)
	local d = 30 + u*(140 + sin(t*2.5 + k*2.1)*70)
	return cos(k*GOLD)*r*d, y*d, sin(k*GOLD)*r*d
end})

add("curve", "stacked waves", {lines = 12, segments = 70, face = true, tilt = 0.1, f = function(u, k, t)
	return (u-0.5)*520, (k-6.5)*26 + sin(u*9 + t*2.4 + k*0.55)*20, sin(u*5 - t + k*0.3)*50
end})

add("curve", "cat cradle", {lines = 30, segments = 1, tilt = 0.25, f = function(u, k, t)
	local a = k*TAU/30
	local twist = sin(t*0.8)*2.6
	local b = a + twist*u
	return cos(b)*150, (u-0.5)*320, sin(b)*150
end})

add("curve", "comet knots", {lines = 5, segments = 150, f = function(u, k, t)
	local a = u*TAU
	local p, q = 2, 2*k + 1
	local d = 100 + cos(q*a + t)*42
	local x, y, z = cos(p*a)*d, sin(q*a + t)*42, sin(p*a)*d
	return rotate(x, y, z, k*1.25, k*0.6, 0)
end})

----------------------------------------------------------------
-- tumbling solids (14)
----------------------------------------------------------------

add("swarm", "cube wall wave", {n = 112, face = true, tilt = 0.1, f = function(i, n, t)
	local x, y = (i-1) % 14 - 6.5, floor((i-1)/14) - 3.5
	local wave = sin(sqrt(x*x + y*y)*0.9 - t*3)
	return x*34, y*34, wave*40, 11, wave*0.8, wave*0.8
end})

add("swarm", "icosahedron orbit", {n = 16, solid = ICOSA, tilt = 0.55, f = function(i, n, t)
	local a = i*TAU/n + t*0.6
	return cos(a)*190, sin(a*2 + t)*30, sin(a)*190, 17, t + i, t*0.7 + i
end})

add("swarm", "tetra vortex", {n = 70, solid = TETRA, tilt = 0.5, f = function(i, n, t, r)
	local u = frac(i/n + t*0.07)
	local d = 40 + u*220
	local a = i*GOLD + t*(2 - u)
	return cos(a)*d, 90 - u*190, sin(a)*d, 5 + u*9, a, t*2 + i
end})

add("swarm", "octahedron helix", {n = 40, solid = OCTA, tilt = 0.12, f = function(i, n, t)
	local u = i/n
	local a = u*TAU*4 + t*1.3
	return (u-0.5)*520, sin(a)*90, cos(a)*90, 10 + sin(a)*3, t + i*0.4, a
end})

add("swarm", "cube rain", {n = 60, tilt = 0, f = function(i, n, t, r)
	local y = frac(r[2] + t*(0.12 + r[3]*0.14))*440 - 220
	return (r[1]-0.5)*520, y, (r[3]-0.5)*240, 6 + r[1]*10, t*r[2]*3, t*r[3]*3
end})

add("swarm", "nested cubes", {n = 7, f = function(i, n, t)
	local turn = t*0.5 + i*sin(t*0.6)*0.32
	return 0, 0, 0, 12 + i*11, turn, turn*1.3
end})

add("swarm", "crystal cluster", {n = 46, solid = OCTA, f = function(i, n, t, r)
	local x, y, z = ball(i, n)
	local d = 70 + r[1]*100 + sin(t*2 + i)*18
	return x*d, y*d, z*d, 7 + r[2]*14, t*0.6 + i, r[3]*TAU
end})

add("swarm", "marching snake", {n = 44, tilt = 0.45, f = function(i, n, t)
	local u = t*1.1 - i*0.085
	return sin(u)*195, sin(u*2.3)*55, sin(u*1.7)*140, 17 - i*0.3, u, u*1.4
end})

add("swarm", "domino circle", {n = 36, tilt = 0.65, f = function(i, n, t)
	local a = i*TAU/n
	local lift = max(0, sin(a*3 - t*4))
	return cos(a)*185, -lift*55, sin(a)*185, 9 + lift*11, lift*pi/2, -a
end})

add("swarm", "rubiks breathing", {n = 27, f = function(i, n, t)
	local j = i-1
	local x, y, z = j % 3 - 1, floor(j/3) % 3 - 1, floor(j/9) - 1
	local gap = 62 + max(0, sin(t*1.6))*48
	--one slice at a time gets a quarter turn
	local angle = 0
	if y == floor(t*0.5) % 3 - 1 then
		local p = min(1, frac(t*0.5)*1.6)
		angle = p*p*(3 - 2*p)*pi/2
	end
	return (x*cos(angle) - z*sin(angle))*gap, y*gap, (x*sin(angle) + z*cos(angle))*gap, 24, 0, -angle
end})

add("swarm", "asteroid belt", {n = 90, solid = ICOSA, tilt = 0.4, f = function(i, n, t, r)
	if i == 1 then
		return 0, 0, 0, 42, t*0.3, t*0.2
	end
	local d = 140 + r[1]*100
	local a = r[2]*TAU + t*60/d
	return cos(a)*d, (r[3]-0.5)*36, sin(a)*d, 3 + r[3]*6, t*r[1]*4, t*r[2]*4
end})

add("swarm", "skyline bounce", {n = 48, tilt = 0.4, f = function(i, n, t, r)
	local x, z = (i-1) % 12 - 5.5, floor((i-1)/12) - 1.5
	local y = -abs(sin(t*2.6 + x*0.5 + z*0.9))*110 + 80
	return x*40, y, z*60, 13, 0, sin(t + i)*0.4
end})

add("swarm", "pyramid stack", {n = 55, solid = TETRA, tilt = 0.25, f = function(i, n, t)
	local layer, first = 0, 1
	while i >= first + (layer+1)^2 and layer < 4 do
		first = first + (layer+1)^2
		layer = layer + 1
	end
	local side = layer+1
	local k = i - first
	local float = sin(t*2 - layer*0.9)*12
	return (k % side - layer/2)*48, layer*52 - 100 + float, (floor(k/side) - layer/2)*48, 14, t*0.8, t*1.1
end})

add("swarm", "gyroscope beads", {n = 54, solid = OCTA, f = function(i, n, t)
	local ring = i % 3
	local a = floor((i-1)/3)*TAU/18 + t*(0.8 + ring*0.35)
	local d = 100 + ring*48
	local x, y, z = cos(a)*d, sin(a)*d, 0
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
	return 0, 0, (i - n/2)*8, i*14, pi/4 + sin(t*0.9 - i*0.17)*1.3, false
end})

add("rings", "hexagon floor", {n = 70, sides = 6, tilt = 0.7, f = function(i, n, t)
	local x, z = (i-1) % 10, floor((i-1)/10)
	local px = (x - 4.5)*44 + (z % 2)*22
	local pz = (z - 3)*39
	local y = sin(sqrt(px*px + pz*pz)*0.035 - t*3)*32 + 30
	return px, y, pz, 21, 0, true
end})

add("rings", "triangle kaleidoscope", {n = 24, sides = 3, face = true, tilt = 0, f = function(i, n, t)
	local a = i*TAU/12 + t*0.35*(i > 12 and -1 or 1)
	local d = i > 12 and 170 or 80
	return cos(a)*d, sin(a)*d, i > 12 and 30 or -20, 55 + sin(t*2 + i)*18, a*2 + t, false
end})

add("rings", "stacked halos", {n = 18, sides = 40, tilt = 0.3, f = function(i, n, t)
	local v = i/n - 0.5
	return sin(t*1.7 + i*0.45)*75, v*370, cos(t*1.3 + i*0.45)*55, 60 + sin(t*2 - i*0.6)*35, 0, true
end})

add("rings", "bubble rings", {n = 45, sides = 20, tilt = 0, f = function(i, n, t)
	local u = frac(i*0.618 + t*0.1)
	return noise(i*1.9, 1)*270, 200 - u*400, noise(i*2.7, 5)*160, 6 + frac(i*0.37)*24, 0, false
end})

add("rings", "radar pings", {n = 24, sides = 32, tilt = 0.65, f = function(i, n, t)
	local source = i % 4
	local u = frac(floor((i-1)/4)/6 + t*0.3 + source*0.13)
	return (source % 2 - 0.5)*260, 30, (floor(source/2) - 0.5)*220, u*140, 0, true
end})

add("rings", "polygon morph stack", {n = 16, sides = 5, face = true, tilt = 0.1, f = function(i, n, t)
	local breathe = sin(t*1.4 + i*0.4)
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
			local a = i/segments*2*pi
			table.insert(vertices, {cos(a)*radius, sin(a)*radius, 0, 0, 1, 1, 1, alpha})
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
	local mesh = lg.newMesh(vertices, "triangles", "static")
	mesh:setVertexMap(map)
	return mesh
end

--seed and name are optional: without them the scene is a fresh random one
function intromotion.load(seed, name)
	rng = love.math.newRandomGenerator(seed or (os.time() + floor(love.timer.getTime()*1000)))
	clock = 0
	scene = newscene(name)

	gradientmesh = lg.newMesh({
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
	mask, across, field = nil, nil, nil
end

--the intro texts are liquid glass: the letters are drawn into a mask, blurred and cut off again, which rounds them into
--blobs. The blur's slope says which way the glass's surface leans, for its lit rim and the bend in what shows through.
--Over that goes a vibrant colour overlay in the hue of what's behind, with a thin dark edge to read it by

--a gaussian blur in one direction (run across, then down)
local blurcode = [[
	uniform vec2 direction; //the step between samples, a third of the blur's sigma

	vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
	{
		vec4 sum = vec4(0.0);
		float total = 0.0;
		for (int i = -8; i <= 8; i++) {
			float weight = exp(-float(i*i)/18.0);
			sum += Texel(tex, texture_coords + direction*float(i))*weight;
			total += weight;
		}
		return sum/total;
	}
]]

--drawn with the blurred mask as its texture: red is how much letter is here, green/red how solid that letter is
local glasscode = [[
	uniform Image scenery;  //the scene, for what shows through
	uniform Image backdrop; //a blurred copy of it, for the colour
	uniform vec2 size;
	uniform vec3 fallback;  //the hue to use where the backdrop has none
	uniform float px;       //one pixel of the font, on screen
	uniform float time;
	uniform float wobble;

	vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
	{
		//the blobs never sit quite still
		vec2 flow = vec2(sin(screen_coords.y/(px*2.6) + time*2.4), cos(screen_coords.x/(px*3.1) + time*1.9))*px*wobble;
		vec2 p = texture_coords + flow/size;

		vec2 here = Texel(tex, p).rg;
		float v = here.r;
		float aa = 0.7/px;
		float body = smoothstep(0.42 - aa, 0.42 + aa, v);
		float edge = smoothstep(0.17 - aa, 0.17 + aa, v);
		float shadow = smoothstep(0.1, 0.6, Texel(tex, p - vec2(0.45, 0.8)*px/size).r);

		//the surface: flat in the middle of a stroke, rolling off at its sides
		vec2 across = vec2(px*0.4/size.x, 0.0);
		vec2 down = vec2(0.0, px*0.4/size.y);
		vec2 slope = vec2(Texel(tex, p + across).r - Texel(tex, p - across).r, Texel(tex, p + down).r - Texel(tex, p - down).r);
		vec3 normal = normalize(vec3(-slope*2.2, 0.45));
		float depth = smoothstep(0.42, 0.82, v);

		//colour: the hue behind, at full saturation
		vec3 behind = Texel(backdrop, screen_coords/size).rgb;
		float low = min(behind.r, min(behind.g, behind.b));
		vec3 tint = behind - low + fallback*0.01;
		float high = max(tint.r, max(tint.g, tint.b));
		low = min(tint.r, min(tint.g, tint.b));
		vec3 hue = (tint - low)/max(high - low, 0.001);
		//only the hues too dark to read on a dark scene (deep blue) are lifted a little
		float brightness = dot(hue, vec3(0.299, 0.587, 0.114));
		vec3 overlay = mix(hue, vec3(1.0), max(0.0, 0.42 - brightness)/(1.0 - brightness));

		//glass: the scene bent through it under the overlay, lit from the top left, with a bounce at the bottom right
		vec3 through = Texel(scenery, (screen_coords - normal.xy*px*3.0)/size).rgb;
		vec3 glass = mix(through, overlay, 0.82);
		vec3 light = normalize(vec3(-0.5, -0.7, 0.55));
		glass *= 0.9 + 0.25*max(dot(normal, light), 0.0);
		glass += (1.0 - depth)*0.28*mix(overlay, vec3(1.0), 0.5);
		glass += pow(max(dot(normal, normalize(light + vec3(0.0, 0.0, 1.0))), 0.0), 24.0)*0.75*(1.0 - depth*0.6);
		glass += pow(max(dot(normal, normalize(vec3(0.5, 0.7, 0.5))), 0.0), 10.0)*0.3*overlay*(1.0 - depth);

		//the glass over its dark edge, over its shadow
		float under = 1.0 - (1.0 - 0.45*shadow)*(1.0 - 0.72*edge);
		float alpha = body + under*(1.0 - body);
		float solid = clamp(here.g/max(v, 0.001), 0.0, 1.0);
		return vec4(glass*body/max(alpha, 0.001), alpha*solid*color.a);
	}
]]

local blurshader, glassshader

local function newcanvases()
	local w, h = W*scale, H*scale
	canvas = lg.newCanvas(w, h)
	canvas:setFilter("linear", "linear")
	mask, across, field = lg.newCanvas(w, h), lg.newCanvas(w, h), lg.newCanvas(w, h)
	for _, c in ipairs({mask, across, field}) do
		c:setFilter("linear", "linear")
	end
	blurred = {}
	--halved until it's 50 pixels wide or less, so every pixel of the last one is an average of its surroundings
	while w > 50 do
		w, h = floor(w/2), floor(h/2)
		local small = lg.newCanvas(w, h)
		small:setFilter("linear", "linear")
		table.insert(blurred, small)
	end
end

--draws one line of text as liquid glass over this frame's scene. y: the line's middle (game pixels), size: its text
--scale, alpha 0-1, and print draws its letters, in red 255 with green as each letter's own opacity
function intromotion.glasstext(y, size, alpha, print)
	if not (scene and blurred) or alpha <= 0 then
		return
	end
	blurshader = blurshader or lg.newShader(blurcode)
	glassshader = glassshader or lg.newShader(glasscode)

	local w, h = canvas:getDimensions()
	local px = size*scale
	local sigma = px*0.45
	--only the line's own strip of the screen is worked on
	local top, bottom = floor((y - 8*size - 8)*scale), floor((y + 8*size + 8)*scale)

	lg.push("all")
	lg.origin()
	lg.setScissor()
	lg.setShader()
	lg.setCanvas(mask)
	lg.clear(0, 0, 0, 0)
	lg.setBlendMode("alpha")
	print()

	lg.setColor(255, 255, 255, 255)
	lg.setBlendMode("replace", "premultiplied")
	lg.setShader(blurshader)
	lg.setCanvas(across)
	lg.clear(0, 0, 0, 0)
	lg.setScissor(0, top, w, bottom - top)
	blurshader:send("direction", {sigma/3/w, 0})
	lg.draw(mask)
	lg.setScissor()
	lg.setCanvas(field)
	lg.clear(0, 0, 0, 0)
	lg.setScissor(0, top, w, bottom - top)
	blurshader:send("direction", {0, sigma/3/h})
	lg.draw(across)
	lg.pop()

	local c = scene.color1
	local high, low = max(c[1], c[2], c[3]), min(c[1], c[2], c[3])
	glassshader:send("scenery", canvas)
	glassshader:send("backdrop", blurred[#blurred])
	glassshader:send("size", {w, h})
	glassshader:send("fallback", {(c[1]-low)/(high-low), (c[2]-low)/(high-low), (c[3]-low)/(high-low)})
	glassshader:send("px", px)
	glassshader:send("time", clock)
	glassshader:send("wobble", accessibility_reducemotion() and 0 or 0.16)

	lg.push("all")
	lg.origin()
	lg.setScissor(0, top, w, bottom - top)
	lg.setBlendMode("alpha")
	lg.setColor(255, 255, 255, 255*alpha)
	lg.setShader(glassshader)
	lg.draw(field)
	lg.pop()
end

function intromotion.update(dt)
	if not scene then
		return
	end
	dt = min(dt, 1/20) --a slow first frame shouldn't make the scene jump
	if accessibility_reducemotion() then
		dt = dt*REDUCED_SPEED
	end
	clock = clock + dt
end

--the background colours: the bottom one, with the top one fading down over it
local function drawbackdrop()
	setcolor(scene.bottom, 1)
	lg.rectangle("fill", 0, 0, W, H)
	setcolor(scene.top, 1)
	lg.draw(gradientmesh)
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
	lg.push("all")
	lg.setCanvas(canvas)
	lg.origin()
	lg.setScissor()
	lg.scale(scale, scale)
	lg.setLineStyle("smooth")
	lg.setLineJoin("none")

	drawbackdrop()
	lg.setLineWidth(0.8)
	kinds[scene.kind].draw(scene, clock, 1)
	lg.setBlendMode("alpha")

	--soft specks of light floating past, all the way through
	lg.setBlendMode("add")
	for _, b in ipairs(bokeh) do
		local z = (b.z - clock*45) % 520 + 50
		local x, y, k = project(b.x, b.y, z)
		drawglow(x, y, b.size*k, b.size*k, mix(scene.color1, scene.color2, b.mix), depthfade(z, 570)*0.35)
	end
	lg.pop()

	--a blurred copy of it for the texts' colours
	lg.push("all")
	lg.origin()
	lg.setScissor()
	lg.setColor(255, 255, 255, 255)
	lg.setBlendMode("replace", "premultiplied")
	local source = canvas
	for _, small in ipairs(blurred) do
		lg.setCanvas(small)
		lg.draw(source, 0, 0, 0, small:getWidth()/source:getWidth(), small:getHeight()/source:getHeight())
		source = small
	end
	lg.pop()

	lg.push("all")
	lg.setColor(255, 255, 255, 255)
	lg.setBlendMode("alpha", "premultiplied")
	lg.draw(canvas, 0, 0)
	lg.setBlendMode("alpha")
	lg.scale(scale, scale)

	--darker behind the two lines of text, so they stay easy to read
	lg.setColor(0, 0, 0, 215)
	lg.draw(glowmesh, CX, 138, 0, 270, 100)

	--up from black at the start, and gone with the text at the end
	local shown = min(alpha, ease(clock/FADEIN))
	if shown < 1 then
		lg.setColor(0, 0, 0, 255*(1-shown))
		lg.rectangle("fill", 0, 0, W, H)
	end
	lg.pop()
end