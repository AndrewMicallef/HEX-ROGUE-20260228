local Entity = require("src/entities.entity")

local Monster = {}
Monster.__index = Monster
setmetatable(Monster, { __index = Entity })

function Monster.new(q, r, s)
    local self = Entity.new(q, r, s)
    setmetatable(self, Monster)
    self.char = string.char(math.random(65, 90))
	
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

return Monster
