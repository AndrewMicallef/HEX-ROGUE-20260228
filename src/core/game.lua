local Map = require("src/hex.map")
local Player = require("src/entities.player")
local Monster = require("src/entities.monster")
local Input = require("src/systems.input")
local Render = require("src/systems.render")

local Game = {}

function Game:init()
    self.map = Map.new(5) -- radius
    self.player = Player.new(0, 0, 0)
	
	-- spawn some non players
	
	self.monsters = {}
	for i = 1, 5 do
		self.monsters[i] = Monster.new(math.random(-5, 5), math.random(-5, 5), math.random(-5, 5))
	end
	
    self.entities = { self.player,
						unpack(self.monsters)
				}
end

function Game:update(dt)
    Input.update(self)
end

function Game:draw()
    Render.draw(self)
end

function Game:keypressed(key)
    Input.keypressed(self, key)
end

return Game