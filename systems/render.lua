local Layout = require("hex.layout")

local Render = {}

local function drawHex(x, y, size)
    love.graphics.polygon("line",
        x + size * math.cos(math.rad(0)),
        y + size * math.sin(math.rad(0)),
        x + size * math.cos(math.rad(60)),
        y + size * math.sin(math.rad(60)),
        x + size * math.cos(math.rad(120)),
        y + size * math.sin(math.rad(120)),
        x + size * math.cos(math.rad(180)),
        y + size * math.sin(math.rad(180)),
        x + size * math.cos(math.rad(240)),
        y + size * math.sin(math.rad(240)),
        x + size * math.cos(math.rad(300)),
        y + size * math.sin(math.rad(300))
    )
end

function Render.draw(game)
    love.graphics.push()
    love.graphics.translate(640, 360)

    for _, tile in pairs(game.map.tiles) do
        local x, y = Layout.hexToPixel(tile)
        drawHex(x, y, Layout.size)
    end

    -- Draw player
    local px, py = Layout.hexToPixel(game.player)
    love.graphics.print("@", px - 4, py - 8)

    love.graphics.pop()
end

return Render