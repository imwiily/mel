---@class Vector
---@field x number
---@field y number
---@operator unm: Vector
local Vector = {}

Vector.__index = Vector

---@param x? number
---@param y? number
---@return Vector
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
---@return number
function Vector:length()
    return math.sqrt(self:lengthSquared())
end

---@return Vector
function Vector:clone()
    return Vector.new(self.x, self.y)
end

---@return number x # Horizontal coordinate
---@return number y # Vertical coordinate
function Vector:unpack()
    return self.x, self.y
end
---@param other Vector
---@return number
function Vector:distance(other)
    return math.sqrt((other.x - self.x) ^2 + (other.y - self.y)^2)
end

---@return number
function Vector:lengthSquared()
    local x, y = self.x, self.y
    return (x * x) + (y * y)
end

local function isVector(v1)
    return getmetatable(v1) == Vector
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

function Vector.__unm(v)
    local x = -v.x
    local y = -v.y
    return Vector.new(x,y)
end

function Vector.__mul(vector, scalar)
    if type(vector) == "number" then vector, scalar = scalar, vector end
    if not isVector(vector) then
        error("The argument sent is not a vector", 2)
    end
    if type(scalar) ~= "number" then
        error("The argument sent is not a number", 2)
    end

    local x = vector.x * scalar
    local y = vector.y * scalar
    return Vector.new(x,y)
end
local function get_arguments(first_argument, second_argument)
    local vector, number, reverse
    -- argument verification
    if type(first_argument) == "number" and type(second_argument) == "table" then
        vector = second_argument
        number = first_argument
        reverse = true
    else
        vector = first_argument
        number = second_argument
        reverse = false
    end
    if not isVector(vector) then
        error("The first argument sent is not a vector", 2)
    end
    if type(number) ~= "number" then error("Invalid argument, must use a number! You can't divide a vector using a " .. type(number)) end

    return vector, number, reverse
end
function Vector.__div(vector, scalar)
    local vector, scalar, reverse = get_arguments(vector, scalar)
    local x,y
    if reverse then
        if vector.x ~= 0 then
             x = scalar / vector.x
        else
            error("Can't divide a scalar by vector zero", 2)
        end
        if vector.y ~= 0 then
             y = scalar / vector.y
        else
            error("Can't divide a scalar by vector zero", 2)
        end
    else
        if scalar == 0 then
            error("Can't divide a number by 0", 2)
        end
        x = vector.x / scalar
        y = vector.y / scalar
    end
    return Vector.new(x,y)
end

return Vector
