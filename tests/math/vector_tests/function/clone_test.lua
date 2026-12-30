local VectorCloneTest = {}
local Vector = require("mel.math.vector")

local tests = {
    { name = "Clone check tests in the correct order of vector values", v = Vector.new(3,4) },
    { name = "Clone verification tests for unargumented created vectors", v = Vector.new() },
    { name = "Clone check tests for vectors with floating points and negative numbers", v = Vector.new(-1.5, 2.25) }
}

local function test_clone_same_order(vector)
    local clone = vector:clone()

    local same_x = vector.x == clone.x
    local same_y = vector.y == clone.y

    assert(same_x, "x value expected: ".. tostring(vector.x) .. " | x received: " .. tostring(clone.x))
    assert(same_y, "y value expected: ".. tostring(vector.y) .. " | y received: " .. tostring(clone.y))
end
local function test_self_clone()
    local origin = Vector.new(3,4)
    local clone = origin:clone()
    local is_same = rawequal(origin, clone)
    assert(not is_same, "Error! Clone is return itself!", 2)
end
local function test_change_origin()
    local origin = Vector.new(3,4)
    local clone = origin:clone()
    origin.x = 10
    local same_x = origin.x == clone.x
    assert(not same_x, "Error! Changing the origin still change the copy.")
end
local function test_change_copy()
    local origin = Vector.new(3,4)
    local clone = origin:clone()
    clone.x = 10
    local same_x = origin.x == clone.x
    assert(not same_x, "Error! Change the copy still change the origin!")
end

local runner = require("tests.runner")
function VectorCloneTest.test()
    for _, case in ipairs(tests) do
        runner.run(case.name, function ()
            test_clone_same_order(case.v)
        end, true)
    end
    runner.run("Verification tests to see if clone does not return to itself.", test_self_clone, true)
    runner.run("Clone verification tests to see if changing the origin does not change the clone.", test_change_origin, true)
    runner.run("Clone verification tests to see if changing the clone does not change the origin.", test_change_copy, true)
end

return VectorCloneTest
