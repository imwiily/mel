---@class Transform
---@field position Vector
---@field rotation number
---@field scale Vector
local Transform = {}

Transform.__index = Transform

-- Transform creation
local function isVector(vector) return (getmetatable(vector) == require("mel").Vector) end
local function verify(argument, number, need_be)
    if argument == nil then return end
    if type(argument) ~= "number" and not isVector(argument) then
        error("Invalid Transform construction argument#" .. number .. ": argument number #" .. number .. " need be a " .. need_be .. "! Recieved argument: " .. type(argument))
    end
    if number == 1 and need_be == "vector" and isVector(argument) then return end
    if number == 2 and need_be == "number" and type(argument) == "number" then return end
    if number == 3 and need_be == "vector" and isVector(argument) then return end
    error("Invalid type in Transform constructor: Expected: "..need_be.. " Used type: "..type(argument))
end
local function scale_corrector(vector)
    local x, y
    if vector == nil or vector.x == 0 then x = 1
    else x = vector.x end
    if vector == nil or vector.y == 0 then y = 1
    else y = vector.y end
    return require("mel").Vector.new(x,y)
end
local function position_corrector(vector)
    local x, y
    if vector == nil then x =  0
    else x = vector.x end
    if vector == nil then y = 0
    else y = vector.y end
    return require("mel").Vector.new(x,y)
end
local function rotatio_corrector(number)
    local rot
    if number == nil then rot = 0
    else rot = number end
    return rot
end
function Transform.new(position, number, scale)
    verify(position, 1, "vector")
    verify(number, 2, "number")
    verify(scale, 3, "vector")

    local pos, rotation, scale = position_corrector(position), rotatio_corrector(number), scale_corrector(scale)

    local transform = {
        position = pos,
        rotation = rotation,
        scale = scale
    }
    setmetatable(transform, Transform)
    return transform
end

-- Transform cloning
function Transform:clone()
    return Transform.new(self.position, self.rotation, self.scale)
end

return Transform
