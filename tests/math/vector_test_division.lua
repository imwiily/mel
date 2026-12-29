local VectorDivisionTest = {}
local Vector = require("mel.math.vector")

local randomTable = {}
local vector = Vector.new(10,20)
local vector_x_zero = Vector.new(0, 20)
local vector_y_zero = Vector.new(10, 0)

local test = {
    { name = "Trying to use string as second argument", vector = vector, scalar = "text", message = "You can't divide a vector using a string" },
    { name = "Trying to use boolean as second argument", vector = vector, scalar = true, message = "You can't divide a vector using a boolean" },
    { name = "Trying to use table or another vector as second argument", vector = vector, scalar = randomTable, message = "You can't divide a vector using a table or another vector" },
    { name = "Trying to divide a vector by 0", vector = vector, scalar = 0, message = "Can't divide a number by 0" },
    -- { name = "Trying to divide a zero vector.x by scalar ~= 0", vector = vector_x_zero, scalar = 10, message = "Can't divide a scalar by vector zero" },
    -- { name = "Trying to divide a zero vector.y by scalar ~= 0", vector = vector_y_zero, scalar = 10, message = "Can't divide a scalar by vector zero" }
}

local function divide_by_zero(vector, number) return vector / number end

local function test_div_by_zero(name, vector, scalar, error)
    print("starting test: " .. name)
    local ok, message = pcall(divide_by_zero, vector, scalar)
    assert(not ok, "Error in division by zero! " .. "Expected error: " .. error .. " | Actual error: " .. message)
    assert(string.find(message, error, 1, true), "unexpected error: " .. message)
    print("Test passed: " .. name)
end

function VectorDivisionTest.test()
    for _, case in ipairs(test) do
        test_div_by_zero(case.name, case.vector, case.scalar, tostring(case.message))
    end
end

return VectorDivisionTest