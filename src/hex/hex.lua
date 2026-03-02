local Hex = {}

function Hex.new(q, r, s)
    return { q = q, r = r, s = s }
end

function Hex.add(a, b)
    return Hex.new(a.q + b.q, a.r + b.r, a.s + b.s)
end

Hex.directions = {
    { q=1, r=0, s=-1 },
    { q=1, r=-1, s=0 },
    { q=0, r=-1, s=1 },
    { q=-1, r=0, s=1 },
    { q=-1, r=1, s=0 },
    { q=0, r=1, s=-1 },
}

function Hex.neighbor(hex, direction)
    return Hex.add(hex, Hex.directions[direction])
end

return Hex