local VectorDivisionTest = {}
local Vector = require("mel.math.vector")

local randomTable = {}
local vector = Vector.new(10,20)
local vector_x_zero = Vector.new(0, 20)
local vector_y_zero = Vector.new(10, 0)

local test = {
    { name = "Trying to use string as second argument", left = vector, right = "text", message = "Invalid argument, must use a number! You can't divide a vector using a" },
    { name = "Trying to use boolean as second argument", left = vector, right = true, message = "Invalid argument, must use a number! You can't divide a vector using a" },
    { name = "Trying to use table or another vector as second argument", left = vector, right = randomTable, message = "Invalid argument, must use a number! You can't divide a vector using a" },
    { name = "Trying to divide a vector by 0", left = vector, right = 0, message = "Can't divide a number by 0" },
    { name = "Trying to divide a zero vector.x by scalar ~= 0", left = 10, right = vector_x_zero, message = "Can't divide a scalar by vector zero" },
    { name = "Trying to divide a zero vector.y by scalar ~= 0", left = 10, right = vector_y_zero, message = "Can't divide a scalar by vector zero" },
    { name = "Trying to divide a vector by nil", left = vector, right = nil, message = "Can't divide a vector by nil value" }

    -- 
}

local function divide(left, number) return left / number end

local function test_div_by_zero(name, left, right, error)
    local ok, message = pcall(divide, left, right)
    assert(not ok, "Error in division by zero! " .. "Expected error: " .. error .. " | Actual error: " .. tostring(message))
    assert(string.find(message, error, 1, true), "unexpected error: " .. tostring(message))
end

local function test_division()
    local vector = Vector.new(10, 20)
    local vector_zero = Vector.new(0, 20)

    local left, right, zero = Vector.new(5, 10),  Vector.new(0.2, 0.1), Vector.new(0, 2) -- vector / 2
    local left_div = vector / 2
    local right_div = 2 / vector
    local zero_div = vector_zero/10

    local left_correct = left_div.x == left.x and left_div.y == left.y
    local right_correct = right_div.x == right.x and right_div.y == right.y
    local zero_correct = zero_div.x == zero.x and zero_div.y == zero.y


    assert(left_correct, "Error in division system! " .. "Expected: " .. tostring(left.unpack()) .. " returning: " .. tostring(left_div))
    assert(right_correct, "Error in division system! " .. "Expected: " .. tostring(right.unpack()) .. " returning: " .. tostring(right_div))
    assert(zero_correct, "Error in division system! " .. "Expected: " .. tostring(zero.unpack()) .. " returning: " .. tostring(zero_div))
end

function VectorDivisionTest.test()
    for _, case in ipairs(test) do
        test_div_by_zero(case.name, case.left, case.right, tostring(case.message))
    end
    test_division()
end

return VectorDivisionTest