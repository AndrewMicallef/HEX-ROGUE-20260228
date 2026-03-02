local Entity = {}
Entity.__index = Entity

function Entity.new(q, r, s)
    return setmetatable({
        q=q, r=r, s=s
    }, Entity)
end

return Entity