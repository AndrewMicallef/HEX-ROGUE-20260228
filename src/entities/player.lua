local Entity = require("src/entities.entity")

local Player = {}
Player.__index = Player
setmetatable(Player, { __index = Entity })

function Player.new(q, r, s)
    local self = Entity.new(q, r, s)
    setmetatable(self, Player)
    self.char = "@"
	
	self.stats = 
	{
		MV = rdN(3,4), -- movement
		HP = rdN(3,6), -- Health
		CS = rdN(3,6), -- Combat Strength
		LK = rdN(3,6), -- Luck
	}
	
	self.color = {math.random(), math.random(), math.random()}
	
    return self
end

function Player.tostring()
	-- TODO print player stats
end

return Player
