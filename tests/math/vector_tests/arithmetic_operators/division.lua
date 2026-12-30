local VectorDivisionTest = {}
local Vector = require("mel.math.vector")

local tests = {
    { name = "Testing vector division normally", vector = Vector.new(10, 20), scalar = 2, v_expected = Vector.new(5, 10), v_left = true },
    { name = "Testing reverse vector division", vector = Vector.new(10, 20), scalar = 2, v_expected = Vector.new(0.2, 0.1), v_left = false },
    { name = "Testing division with a vector.x equals zero", vector = Vector.new(0, 20), scalar = 10, v_expected = Vector.new(0, 2), v_left = true },
    { name = "Testing division with a zero scale in the numerator", vector = Vector.new(10, 20), scalar = 0, v_expected = Vector.new(0, 0), v_left = false },
    { name = "Testing division with a vector.y equals zero", vector = Vector.new(10, 0), scalar = 2, v_expected = Vector.new(5, 0), v_left = true },
    { name = "Testing division with one of the two vector values equal to zero", vector = Vector.new(), scalar = 3, v_expected = Vector.new(0, 0), v_left = true },
    { name = "Testing division with a negative divider", vector = Vector.new(10, -20), scalar = -2, v_expected = Vector.new(-5, 10), v_left = true },
    { name = "Testing division with a fractional divider", vector = Vector.new(3, -5), scalar = 0.5, v_expected = Vector.new(6, -10), v_left = true },
    { name = "Testing division with a unit divider", vector = Vector.new(3, -5), scalar = 1, v_expected = Vector.new(3, -5), v_left = true },
    { name = "Testing division with a negative component in the denominator", vector = Vector.new(-3, 4), scalar = 12, v_expected = Vector.new(-4, 3), v_left = false },
    { name = "Testing division with a negative scale on the left", vector = Vector.new(2, -3), scalar = -6, v_expected = Vector.new(-3, 2), v_left = false }
}

local function test_division(vector, scalar, v_expected, v_left)
    local v_result
    if v_left then
        v_result = vector / scalar
    else v_result = scalar / vector
    end
    local x_correct = v_result.x == v_expected.x
    local y_correct = v_result.y == v_expected.y
    assert(x_correct, "Error in division system! " .. "Expected: x = " .. v_expected.x .. " | calculated: x = " .. tostring(v_result.x))
    assert(y_correct, "Error in division system! " .. "Expected: y = " .. v_expected.y .. " | calculated: y = " .. tostring(v_result.y))
end

local function fraction_division_test()
    local v_result = Vector.new(1, 2) / 3
    local x_expected = 0.33333333333
    local y_expected = 0.66666666667
    local x_is_close = math.abs(v_result.x - x_expected) < 0.000001
    local y_is_close = math.abs(v_result.y - y_expected) < 0.000001
    assert(x_is_close, assert("Error to calculate distance! Expected value: " .. x_expected .. ", calculated value: " .. tostring(v_result.x)))
    assert(y_is_close, assert("Error to calculate distance! Expected value: " .. y_expected .. ", calculated value: " .. tostring(v_result.y)))
end

local runner = require("tests.runner")
function VectorDivisionTest.test()
    for _, case in ipairs(tests) do
        runner.run(
            case.name,
            function ()
                test_division(case.vector, case.scalar, case.v_expected, case.v_left)
            end,
            true
        )
    end
    runner.run("Testing vector division system with dizima periotica as a result.", fraction_division_test, true)
end
return VectorDivisionTest
