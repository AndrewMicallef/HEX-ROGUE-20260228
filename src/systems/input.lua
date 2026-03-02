local Hex = require("src/hex.hex")

local Input = {}

function Input.update(game)
end

local keyToDir = {
	w = 3, -- +q
	c = 6, -- -q
	a = 4, -- s
    f = 1, -- 
	e = 2,
	x = 5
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