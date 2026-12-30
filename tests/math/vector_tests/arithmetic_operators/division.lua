local VectorDivisionTest = {}
local Vector = require("mel.math.vector")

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
    runner.run("Testing vector division system with number.", test_division, true)
end
return VectorDivisionTest
