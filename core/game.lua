local Map = require("hex.map")
local Player = require("entities.player")
local Input = require("systems.input")
local Render = require("systems.render")

local Game = {}

function Game:init()
    self.map = Map.new(20) -- radius
    self.player = Player.new(0, 0, 0)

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