local Layout = require("hex.layout")

local Render = {}

local function drawHex(x, y, size, orientation)
	if orientation == nil then
		orientation = 'flat'
	end

	local verticies, angles = {}, {}
	
	angles['flat'] = {30, 90, 150, 210, 270, 330}
	angles['pointy'] = {0,60,120,180,240,300}
	
	
	vertices = {}
	local i = 1
	for j, angle in pairs(angles[orientation]) do
	
		verticies[i] = x + size * math.cos(math.rad(angle))
		verticies[i+1] = y + size * math.sin(math.rad(angle))

		i = i + 2
	end
	
	love.graphics.polygon("line", verticies)
	
	
end

function Render.draw(game)

	local ww, hh = love.graphics.getDimensions()
    love.graphics.push()
    love.graphics.translate(ww / 2, hh / 2)

    for _, tile in pairs(game.map.tiles) do
        local x, y = Layout.hexToPixel(tile)
        drawHex(x, y, Layout.size)
    end

    -- Draw player
    local px, py = Layout.hexToPixel(game.player)
    love.graphics.print("@", px - 4, py - 8)

	-- Draw Direction vectors
	local Q, R, S, O = {}, {}, {}, {}
	Q.q, Q.r = 1,0
	R.q, R.r = 0,1
	S.q, S.r = 1,-1
	O.q, O.r = 0,0
	
	local ox, oy =Layout.hexToPixel(O)
	local qx, qy =Layout.hexToPixel(Q)
	local rx, ry =Layout.hexToPixel(R)
	local sx, sy =Layout.hexToPixel(S)
	
	love.graphics.setColor(255*.8,255*.25,255*0)
	love.graphics.line(qx,qy,ox,oy)
		
	love.graphics.setColor(255*0,255*.8,255*.25)
	love.graphics.line(rx,ry,ox,oy)
		
	love.graphics.setColor(255*.25,255*0,255*.8)
	love.graphics.line(sx,sy,ox,oy)

	love.graphics.setColor(255,255,255)
	-- love.graphics.draw()


	
	
    love.graphics.pop()
end

return Render