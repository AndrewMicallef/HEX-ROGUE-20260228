local Entity = require("src/entities.entity")

local Player = {}
Player.__index = Player
setmetatable(Player, { __index = Entity })

function Player.new(q, r, s)
    local self = Entity.new(q, r, s)
    setmetatable(self, Player)
    self.char = "@"
    return self
end

return Player