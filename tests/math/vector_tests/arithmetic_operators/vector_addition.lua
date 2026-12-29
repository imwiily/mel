local VectorAddition = {}
local Vector = require("mel.math.vector")

local tests = {
    { name = "Addition tests with standard values", v1 = Vector.new(1, 2), v2 = Vector.new(10, 20), v_expected = Vector.new(11, 22) },
    { name = "Addition tests with inverted standard values", v1 = Vector.new(10, 20), v2 = Vector.new(1, 2), v_expected = Vector.new(11, 22) },
    { name = "Addition tests with combinations of signals", v1 = Vector.new(-3, 7), v2 = Vector.new(5, -2), v_expected = Vector.new(2, 5) },
    { name = "Addition tests with component cancellation", v1 = Vector.new(3, -4), v2 = Vector.new(-3, 4), v_expected = Vector.new(0,0) },
    { name = "Zero vector addition tests", v1 = Vector.new(4, -2), v2 = Vector.new(), v_expected = Vector.new(4, -2) },
    { name = "Addition tests with floating number", v1 = Vector.new(1.25, -0.5), v2 = Vector.new(0.5, 2), v_expected = Vector.new(1.75, 1.5) }
}

---@param v1 Vector
---@param v2 Vector
---@param v_expected Vector
local function test_addition(v1, v2, v_expected)
    local sum_x = v1.x + v2.x
    local sum_y = v1.y + v2.y
    local correct_x = sum_x == v_expected.x
    local correct_y = sum_y == v_expected.y
    assert(correct_x, "The sum of vector x is incorrect! Expected: " .. tostring(v_expected.x) .. " | calculated: " .. tostring(sum_x))
    assert(correct_y, "The sum of vector y is incorrect! expected: " .. tostring(v_expected.y) .. " | calculated: " .. tostring(sum_y))
end

local runner = require("tests.runner")
function VectorAddition.test()
    for _, case in ipairs(tests) do
        runner.run(case.name,
            function ()
                test_addition(case.v1, case.v2, case.v_expected)
            end,
            true)
    end
end

return VectorAddition
