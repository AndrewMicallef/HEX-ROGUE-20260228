local Layout = require("src/hex.layout")

local Render = {}

local function drawHex(x, y, size, props)
		
	local orientation = props.orientation or 'flat'
	local color = props.color or {0,0,0}
	local verticies, angles = {}, {}
	
	angles.flat = {30, 90, 150, 210, 270, 330}
	angles.pointy = {0,60,120,180,240,300}
	
	
	vertices = {}
	local i = 1
	for j, angle in pairs(angles[orientation]) do
	
		verticies[i] = x + size * math.cos(math.rad(angle))
		verticies[i+1] = y + size * math.sin(math.rad(angle))

		i = i + 2
	end
	
	love.graphics.setColor(unpack(color))
	love.graphics.polygon("fill", verticies)
	love.graphics.setColor(1,1,1)
	love.graphics.polygon("line", verticies)
	
	
end

function Render.draw(game)

	local ww, hh = love.graphics.getDimensions()
    love.graphics.push()
    love.graphics.translate(ww / 2, hh / 2)

	for _, tile in pairs(game.map.tiles) do
        local x, y = Layout.hexToPixel(tile)
	
        drawHex(x, y, Layout.size, {color=tile.color})
    end

    -- Draw player
	local player = game.player
    local px, py = Layout.hexToPixel(game.player)
	love.graphics.setColor(unpack(player.color))
    love.graphics.print(player.char, px - 4, py - 8)
	
	local monsters = game.monsters
	for i, monster in ipairs(game.monsters) do
		local mx, my = Layout.hexToPixel(monster)
		love.graphics.setColor(unpack(monster.color))
		love.graphics.print(monster.char, mx - 4, my - 8)
	end
	
    love.graphics.pop()

	-- Draw Direction vectors
	local Q, R, S, O = {}, {}, {}, {}
	Q.q, Q.r = 1,0
	R.q, R.r = 0,1
	S.q, S.r = 1,-1
	O.q, O.r = 0,0
	
	love.graphics.push()
    love.graphics.translate(5*ww / 8, 5*hh / 8)

	local ox, oy =Layout.hexToPixel(O)
	local qx, qy =Layout.hexToPixel(Q)
	local rx, ry =Layout.hexToPixel(R)
	local sx, sy =Layout.hexToPixel(S)
	
	love.graphics.setColor(.8,.25,0)
	love.graphics.line(qx,qy,ox,oy)
		
	love.graphics.setColor(0,.8,.25)
	love.graphics.line(rx,ry,ox,oy)
		
	love.graphics.setColor(.25,0,.8)
	love.graphics.line(sx,sy,ox,oy)

	love.graphics.setColor(1,1,1)
	love.graphics.pop()
	-- love.graphics.draw()
	
	-- render player stats
	local mv = player.stats.MV
	local hp = player.stats.HP 
	local cs = player.stats.CS
	local lk = player.stats.LK

	love.graphics.printf("MV: " .. mv, 0, 0, 100)
	love.graphics.printf({{.9, .3, .3}, "HP: ", {1,1,1}, hp}, 0, 10, 100)
	love.graphics.printf("CS: " .. cs, 0, 20, 100)
	love.graphics.printf({{.1,.5, .9}, "LK: ", {1,1,1}, lk}, 0, 30, 100)
	
	
	local pq, pr = player.q, player.r
	
	local format = "coords: (%2d, %2d)"
	love.graphics.printf(string.format(format, pq, pr), ww-110, 5, 100, 'right')
	
end

return Render