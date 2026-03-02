local Hex = require("src/hex.hex")

local Map = {}
Map.__index = Map

function Map.new(radius)
    local self = setmetatable({}, Map)
    self.radius = radius
    self.tiles = {}

    for q = -radius, radius do
        for r = -radius, radius do
            local s = -q - r
            if math.abs(s) <= radius then
                local key = q .. "," .. r
                self.tiles[key] = {
                    q=q, r=r, s=s,
                    blocked = false,
					color = {math.random()*.3,
							math.random(),
							math.random()*.3, .3}
                }

            end
        end
    end

    return self
end

function Map:get(q, r)
    return self.tiles[q .. "," .. r]
end

return Map