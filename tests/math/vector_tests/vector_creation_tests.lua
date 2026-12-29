local VectorCreationTests = {}
local Vector = require("mel.math.vector")


local CreationTests = {
    { name = "Vector value inversion verification tests", create = function () return Vector.new(10, 20) end , expected_x = 10, expected_y = 20},
    { name = "Vector creation verification tests without arguments", create = function () return Vector.new() end, expected_x = 0, expected_y = 0},
    { name = "Vector creation verification tests with a single argument", create = function () return Vector.new(10) end, expected_x = 10, expected_y = 0},
    { name = "Vector creation verification tests with only second argument", create = function () return  Vector.new(nil, 20) end, expected_x = 0, expected_y = 20},
    { name = "Vector creation verification tests with explicit nil in the second argument", create = function () return  Vector.new(10, nil) end, expected_x = 10, expected_y = 0},
    { name = "Vector creation verification tests with two explicit nil", create = function () return  Vector.new(nil, nil) end,expected_x = 0, expected_y = 0},
    { name = "Vector creation verification tests with preservation of negative signal", create = function () return  Vector.new(-10, -20) end, expected_x = -10, expected_y = -20},
    { name = "Vector creation verification tests with floating point preservation", create = function () return  Vector.new(1.5, 2.3) end, expected_x = 1.5, expected_y = 2.3},
    { name = "Vector creation verification tests with explicit zero", create = function () return  Vector.new(0, 20) end, expected_x = 0, expected_y = 20}
}

local function value_checker(v, x, y)
    local v_is_vector = getmetatable(v) == Vector
    assert(v_is_vector, "The vector created is not a MEL Vector")
    local vx_is_x = v.x == x
    local vy_is_y = v.y == y
    assert(vx_is_x, "x value expected: ".. tostring(x) .. " | x received: " .. tostring(v.x))
    assert(vy_is_y, "y value expected: ".. tostring(y) .. " | y received: " .. tostring(v.y))
end

local function distint_vector()
    local v1 = Vector.new(2,3)
    local v2 = Vector.new(2,3)
    v1.x = 99
    local is_distint = v1.x ~= v2.x
    assert(is_distint, "reference error in vector: x value is the same as other x value. Both are referencing the same vector")
end

local runner = require("tests.runner")
function VectorCreationTests.test() 
    for _, case in ipairs(CreationTests) do
        runner.run(
            case.name,
            function ()
                value_checker(case.create(), case.expected_x, case.expected_y)
            end,
            true)
    end
    runner.run("Vector verification test with distinct references.", distint_vector, true)
end

return VectorCreationTests