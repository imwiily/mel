local Vector = {}

Vector.__index = Vector

 function Vector.new(x, y)
    if x == nil then x = 0 end
    if y == nil then y = 0 end
    local vector = {
        x = x,
        y = y
    }
    setmetatable(vector, Vector)
    return vector
end

function Vector.length(self)
    return math.sqrt((self.x ^ 2) + (self.y ^ 2))
end

return Vector