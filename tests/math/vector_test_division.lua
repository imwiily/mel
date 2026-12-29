local VectorDivisionTest = {}
local Vector = require("mel.math.vector")

local randomTable = {}
local vector = Vector.new(10,20)
local vector_x_zero = Vector.new(0, 20)
local vector_y_zero = Vector.new(10, 0)

local test = {
    { name = "Testing using string as second argument", left = vector, right = "text", message = "Invalid argument" },
    { name = "Testing using boolean as second argument", left = vector, right = true, message = "Invalid argument" },
    { name = "Testing using table or another vector as second argument", left = vector, right = randomTable, message = "Invalid argument" },
    { name = "Testing trying to divide a vector by 0", left = vector, right = 0, message = "Can't divide a number by 0" },
    { name = "Testing dividing a zero vector.x by scalar ~= 0", left = 10, right = vector_x_zero, message = "Can't divide a scalar by vector zero" },
    { name = "Testing dividing a zero vector.y by scalar ~= 0", left = 10, right = vector_y_zero, message = "Can't divide a scalar by vector zero" },
    { name = "Testing dividing a vector by nil", left = vector, right = nil, message = "Invalid argument" }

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


    assert(left_correct, "Error in division system! " .. "Expected: " .. tostring(left.x) .. " " .. tostring(left.y) .. " returning: " .. tostring(left_div.x) .. " " .. tostring(left_div.y))
    assert(right_correct, "Error in division system! " .. "Expected: " .. tostring(right.x) .. " " .. tostring(right.y) .. " returning: " .. tostring(right_div.x) .. " " .. tostring(right_div.y))
    assert(zero_correct, "Error in division system! " .. "Expected: " .. tostring(zero.x) .. " " .. tostring(zero.y) .. " returning: " .. tostring(zero_div.x) .. " " .. tostring(zero_div.y))
end

local runner = require("tests.runner")
function VectorDivisionTest.test()
    for _, case in ipairs(test) do
        runner.run(case.name, function ()
            test_div_by_zero(case.name, case.left, case.right, tostring(case.message))
        end, true)
    end
    runner.run("Testing vector division system with number.", test_division, true)
end
return VectorDivisionTest