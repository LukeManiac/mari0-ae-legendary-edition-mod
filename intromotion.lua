--Endless 3D motion graphics behind the intro texts, in the style of an After Effects title background.
--Every few seconds a new scene is made up from scratch (its type, colours, camera and layout are all random)
--and eases in over the old one, for as long as the intro is on screen.
--Everything is drawn in game pixels with a tiny perspective camera: no shaders and no assets.
intromotion = {}

local W, H = 400, 224
local CX, CY = W/2, H/2
local FOCAL = 240
local NEAR = 24
local FADEIN = 0.6 --the first scene comes up out of black
local CROSSFADE = 0.7
local SCENE_MIN, SCENE_MAX = 2.2, 3.4
local REDUCED_SPEED = 0.15 --accessibility: reduce motion

local sin, cos, floor, min, max, sqrt, pi = math.sin, math.cos, math.floor, math.min, math.max, math.sqrt, math.pi
local lg = love.graphics

local rng
local current, previous
local clock, transition
local bokeh
local gradientmesh, glowmesh, shademesh
local lastkind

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
						local w = r.width*scalez*(1 - k/segments)*(0.25 + 0.75*math.abs(sin(u*2.3)))
						local ox, oy = -dy/length*w, dx/length*w
						local lastox, lastoy = last.ox or ox, last.oy or oy
						setcolor(r.color, alpha*(1 - k/segments)*0.8, 0.6 + 0.4*math.abs(sin(u*2.3)))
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
-- the generator
----------------------------------------------------------------

local function newscene(start)
	local kind
	repeat
		kind = kindnames[rng:random(#kindnames)]
	until kind ~= lastkind
	lastkind = kind

	local hue = rng:random()
	local hue2 = hue + random(0.12, 0.4)*randomsign()
	local scene = {
		kind = kind,
		start = start,
		duration = random(SCENE_MIN, SCENE_MAX),
		color1 = hsv(hue, 0.75, 1),
		color2 = hsv(hue2, 0.7, 1),
		accent = hsv(hue2 + 0.08, 0.3, 1),
		top = hsv(hue, 0.8, 0.09),
		bottom = hsv(hue2, 0.75, 0.24),
		ground = hsv(hue, 0.8, 0.07),
		roll = random(-0.12, 0.12),
	}
	kinds[kind].new(scene)
	return scene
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

function intromotion.load(seed)
	rng = love.math.newRandomGenerator(seed or (os.time() + floor(love.timer.getTime()*1000)))
	clock = 0
	lastkind = nil
	previous = nil
	transition = 0
	current = newscene(0)

	gradientmesh = lg.newMesh({
		{0, 0, 0, 0, 1, 1, 1, 1}, {W, 0, 0, 0, 1, 1, 1, 1},
		{W, H, 0, 0, 1, 1, 1, 0}, {0, H, 0, 0, 1, 1, 1, 0},
	}, "fan", "static")
	glowmesh = softdisc(0.25)
	shademesh = softdisc(0.6)

	bokeh = {}
	for i = 1, 36 do
		bokeh[i] = {x = random(-320, 320), y = random(-190, 190), z = random(0, 520), size = random(2, 7), mix = rng:random()}
	end
end

function intromotion.unload()
	current, previous, bokeh = nil, nil, nil
	gradientmesh, glowmesh, shademesh = nil, nil, nil
end

function intromotion.update(dt)
	if not current then
		return
	end
	dt = min(dt, 1/20) --a slow first frame shouldn't skip a scene
	if accessibility_reducemotion() then
		dt = dt*REDUCED_SPEED
	end
	clock = clock + dt
	if clock - current.start >= current.duration then
		previous = current
		current = newscene(clock)
		transition = clock
	end
	if previous and clock - transition >= CROSSFADE then
		previous = nil
	end
end

--the background colours: the bottom one, with the top one fading down over it
local function drawbackdrop(scene, alpha)
	setcolor(scene.bottom, alpha)
	lg.rectangle("fill", 0, 0, W, H)
	setcolor(scene.top, alpha)
	lg.draw(gradientmesh)
end

local function drawscene(scene, alpha, zoom)
	lg.push()
	lg.translate(CX, CY)
	lg.scale(zoom, zoom)
	lg.translate(-CX, -CY)
	lg.setLineWidth(0.8)
	kinds[scene.kind].draw(scene, clock - scene.start, alpha)
	lg.setBlendMode("alpha")
	lg.pop()
end

--alpha 0-1
function intromotion.draw(alpha)
	if not current or alpha <= 0 then
		return
	end
	lg.push("all")
	lg.scale(scale, scale)
	lg.setLineStyle("smooth")
	lg.setLineJoin("none")

	local p = previous and ease((clock - transition)/CROSSFADE) or 1
	local reduced = accessibility_reducemotion()

	drawbackdrop(previous or current, 1)
	if previous then
		drawbackdrop(current, p)
		--the old scene flies past the camera as the new one comes up from behind it
		drawscene(previous, 1-p, reduced and 1 or 1 + p*0.6)
		drawscene(current, p, reduced and 1 or 0.7 + p*0.3)
	else
		drawscene(current, 1, 1)
	end

	--soft specks of light floating past, all the way through
	lg.setBlendMode("add")
	for _, b in ipairs(bokeh) do
		local z = (b.z - clock*45) % 520 + 50
		local x, y, k = project(b.x, b.y, z)
		drawglow(x, y, b.size*k, b.size*k, mix(current.color1, current.color2, b.mix), depthfade(z, 570)*0.35)
	end
	lg.setBlendMode("alpha")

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