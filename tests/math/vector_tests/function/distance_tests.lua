local DistanceTest = {}
local Vector = require("mel.math.vector")

local tests = {
    { name = "Distance test with standard values", v1 = Vector.new(1,2), v2 = Vector.new(4,6), expected = 5 },
    { name = "Distance test with standard values, reversing previous values", v1 = Vector.new(4,6), v2 = Vector.new(1,2), expected = 5 },
    { name = "Distance test with equal values, no distance", v1 = Vector.new(2, 3), v2 = Vector.new(2,3), expected = 0 },
    { name = "Distance test with horizontal distance", v1 = Vector.new(-3,2), v2 = Vector.new(4,2), expected = 7 },
    { name = "Distance test with vertical distance", v1 = Vector.new(2,-3), v2 = Vector.new(2,5), expected = 8 },
    { name = "Distance test from negative to positive coordinates", v1 = Vector.new(-2, -3), v2 = Vector.new(1,1), expected = 5 },
    { name = "Distance test to origin (0, 0)", v1 = Vector.new(0,0), v2 = Vector.new(-6, 8), expected = 10}
}

local function test_function(v1, v2, expected)
    local distance = v1:distance(v2)
    local is_expected = distance == expected
    assert(is_expected, assert("Error to calculate distance! Expected value: " .. expected .. ", calculated value: " .. distance))
end

local function floating_test()
    local v1 = Vector.new(0.5, 0.5)
    local v2 = Vector.new(1.5, 1.5)
    local expected = 1.41421356237
    local distance = v1:distance(v2)
    local is_close = math.abs(distance - expected) < 0.000001
    local is_expected = false
    if is_close then
        is_expected = true
    end
    assert(is_expected, "Error to calculate distance! Expected value: " .. expected .. ", calculated value: " .. distance)
end

local function same_object_both_side()
    local v = Vector.new(7, -2)
    local distance = v:distance(v)
    local is_expected = math.ceil(distance) == 0
    assert(is_expected, "Error to calculate distance! Expected value: " .. 0 .. ", calculated value: " .. tostring(distance))
end

local runner = require("tests.runner")
function DistanceTest.test()
    for _, case in ipairs(tests) do
        runner.run(case.name,
            function ()
            test_function(case.v1, case.v2, case.expected)
            end, true)
    end
    runner.run("Distance test with the same object on both sides", same_object_both_side, true)
    runner.run("Distance test with floating numbers", floating_test, true)
end

return DistanceTest
