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

function Vector:length()
    return math.sqrt(self:lengthSquared())
end

function Vector:clone()
    return Vector.new(self.x, self.y)
end

function Vector:unpack()
    return self.x, self.y
end

function Vector:distance(other)
    return math.sqrt((other.x - self.x) ^2 + (other.y - self.y)^2)
end

function Vector:lengthSquared()
    return (self.x^2) + (self.y^2)
end

function Vector.__add(v1, v2)
    local x = v1.x + v2.x
    local y = v1.y + v2.y
    return Vector.new(x,y)
end

function Vector.__sub(v1, v2)
    local x = v1.x - v2.x
    local y = v1.y - v2.y
    return Vector.new(x,y)
end

function Vector.__unm(v1)
    local x = -v1.x
    local y = -v1.y
    return Vector.new(x,y)
end

function Vector.__mul(vector, number)
    if type(vector) == "number" then vector, number = number, vector end
    local x = vector.x * number
    local y = vector.y * number
    return Vector.new(x,y)
end

return Vector