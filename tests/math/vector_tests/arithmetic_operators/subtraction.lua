local VectorSubtraction = {}
local Vector = require("mel.math.vector")

local tests = {
    { name = "Subtaration tests with standard numbers", v1 = Vector.new(5,6), v2 = Vector.new(2,1), v_expected = Vector.new(3,5)},
    { name = "Subtaration tests with inverted standard numbers", v1 = Vector.new(2, 1), v2 = Vector.new(5, 6), v_expected = Vector.new(-3, -5)},
    { name = "Equal number subtaration tests", v1 = Vector.new(3, -4), v2 = Vector.new(3, -4), v_expected = Vector.new(0, 0)},
    { name = "Subtaration tests with zero vector on the right", v1 = Vector.new(3, -4), v2 = Vector.new(), v_expected = Vector.new(3, -4)},
    { name = "Subtaration tests with zero vector on the left", v1 = Vector.new(), v2 = Vector.new(3, -4), v_expected = Vector.new(-3, 4)},
    { name = "Floating number subtaration tests", v1 = Vector.new(-1.5, 3), v2 = Vector.new(-2, 0.5), v_expected = Vector.new(0.5, 2.5)}
}
---@param v1 Vector
---@param v2 Vector
---@param v_expected Vector
local function test_subtraction(v1, v2, v_expected)
    local v_sub = v1 - v2
    local correct_x = v_sub.x == v_expected.x
    local correct_y = v_sub.y == v_expected.y
    assert(correct_x, "The subtraction of vector x is incorrect! Expected: " .. tostring(v_expected.x) .. " | calculated: " .. tostring(v_sub.x))
    assert(correct_y, "The subtraction of vector y is incorrect! expected: " .. tostring(v_expected.y) .. " | calculated: " .. tostring(v_sub.y))
end

local runner = require("tests.runner")
function VectorSubtraction.test()
    for _, case in ipairs(tests) do
        runner.run(
            case.name,
            function ()
                test_subtraction(case.v1, case.v2, case.v_expected)
            end,
            true
        )
    end
end

return VectorSubtraction
