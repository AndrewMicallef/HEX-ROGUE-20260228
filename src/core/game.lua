local Map = require("src/hex.map")
local Player = require("src/entities.player")
local Input = require("src/systems.input")
local Render = require("src/systems.render")

local Game = {}

function Game:init()
    self.map = Map.new(5) -- radius
    self.player = Player.new(0, 0, 0)

	local mv = self.player.stats.MV
	local hp = self.player.stats.HP 
	local cs = self.player.stats.CS
	local lk = self.player.stats.LK

	print("MV:" .. mv)
	print("HP:" .. hp)
	print("CS:" .. cs)
	print("LK:" .. lk)

    self.entities = { self.player }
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