local Hex = require("hex.hex")

local Input = {}

function Input.update(game)
end

local keyToDir = {
    q = 4, w = 3, e = 2,
    a = 5, d = 1,
    z = 6, x = 6, c = 1
}

function Input.keypressed(game, key)
    local dir = keyToDir[key]
    if not dir then return end

    local player = game.player
    local nextHex = Hex.neighbor(player, dir)

    if game.map:get(nextHex.q, nextHex.r) then
        player.q = nextHex.q
        player.r = nextHex.r
        player.s = nextHex.s
    end
end

return Input