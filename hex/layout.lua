-- convert hex to pixel coordinates

local Layout = {}

Layout.size = 32

function Layout.hexToPixel(hex)
    local y = Layout.size * (3/2 * hex.r)
    local x = Layout.size * (math.sqrt(3) * hex.q + math.sqrt(3)/2 * hex.r)
    return x, y
end

return Layout