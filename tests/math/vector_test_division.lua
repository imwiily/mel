local VectorDivisionTest = {}
local Vector = require("mel.math.vector")

local randomTable = {}
local vector = Vector.new(10,20)
local vector_x_zero = Vector.new(0, 20)
local vector_y_zero = Vector.new(10, 0)

local test = {
    { name = "Trying to use string as second argument", left = vector, right = "text", message = "You can't divide a vector using a string" },
    { name = "Trying to use boolean as second argument", left = vector, right = true, message = "You can't divide a vector using a boolean" },
    { name = "Trying to use table or another vector as second argument", left = vector, right = randomTable, message = "You can't divide a vector using a table or another vector" },
    { name = "Trying to divide a vector by 0", left = vector, right = 0, message = "Can't divide a number by 0" },
    { name = "Trying to divide a zero vector.x by scalar ~= 0", left = 10, right = vector_x_zero, message = "Can't divide a scalar by vector zero" },
    { name = "Trying to divide a zero vector.y by scalar ~= 0", left = 10, right = vector_y_zero, message = "Can't divide a scalar by vector zero" }
}

local function divide_by_zero(left, number) return left / number end

local function test_div_by_zero(name, left, right, error)
    print("starting test: " .. name)
    local ok, message = pcall(divide_by_zero, left, right)
    assert(not ok, "Error in division by zero! " .. "Expected error: " .. error .. " | Actual error: " .. tostring(message))
    assert(string.find(message, error, 1, true), "unexpected error: " .. tostring(message))
    print("Test passed: " .. name)
end

function VectorDivisionTest.test()
    for _, case in ipairs(test) do
        test_div_by_zero(case.name, case.left, case.right, tostring(case.message))
    end
end

return VectorDivisionTest