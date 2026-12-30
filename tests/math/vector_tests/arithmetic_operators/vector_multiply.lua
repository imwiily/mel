local VectorMultiply = {}
local Vector = require("mel.math.vector")

local tests = {
    {name = "Right-scaled multiplacership tests", v = Vector.new(4,5), scalar = 3, v_expected = Vector.new(12,15), right = true},
    {name = "Left-scaled multiplacership tests", v = Vector.new(4, 5), scalar = 3, v_expected = Vector.new(12,15), right = false},
    {name = "Multiplating tests zeroing the components", v = Vector.new(-2, 4), scalar = 0, v_expected = Vector.new(0, 0), right = true},
    {name = "Multiplating tests zeroing the components on the left", v = Vector.new(3, -6), scalar = 0, v_expected = Vector.new(0, 0), right = false},
    {name = "Multiplacation tests preserving values", v = Vector.new(-3, 7), scalar = 1, v_expected = Vector.new(-3, 7),right = true},
    {name = "Multiplacation tests by inverting the signal and applying the scale", v = Vector.new(3, -4), scalar = -2, v_expected = Vector.new(-6, 8), right = true},
    {name = "Multiplacation tests applying fractional scale to the left", v = Vector.new(-3, 5), scalar = 0.5, v_expected = Vector.new(-1.5, 2.5), right = false},
    {name = "Multiplacership tests scaling vector zero", v = Vector.new(), scalar = 10, v_expected = Vector.new(0, 0), right = true}
}

local function test_mul(v, scalar, v_expected, right)
    local result;
    if right then
        result = v * scalar
    else
        result = scalar * v
    end
    local x_same = result.x == v_expected.x
    local y_same = result.y == v_expected.y
    assert(x_same, "Error in multiply vector system! Expected x: " .. v_expected.x .. ", calculated: " .. result.x)
    assert(y_same, "Error in multiply vector system! Expected t: " .. v_expected.y .. ", calculated: " .. result.y)
end

local runner = require("tests.runner")
function VectorMultiply.test()
    for _, case in ipairs(tests) do
        runner.run(
            case.name,
            function ()
                test_mul(case.v, case.scalar, case.v_expected, case.right)
            end,
            true
        )
    end
end

return VectorMultiply
