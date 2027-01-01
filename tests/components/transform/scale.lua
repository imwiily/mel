local Scale = {}

local runner = require("tests.runner")
local assertion = require("tests.assertions")
local mel = require("mel")

--#region Scale converter tests

local scale_converter_suites = {
    { name = "Two zeros", scale = mel.Vector.new(0, 0) },
    { name = "Zero in X", scale = mel.Vector.new(0, 7) },
    { name = "Zero in Y", scale = mel.Vector.new(-3, 0) },
    { name = "Two negative values", scale = mel.Vector.new(-2, -4) },
    { name = "Fraction less than a module", scale = mel.Vector.new(0.25, -0.5) },
    { name = "Vector with one arg", scale = mel.Vector.new(4) }
}

local function scale_converter(s)
    local t = mel.Transform.new(nil, nil, s)
    local x, y
    if s.x == nil or s.x == 0 then x = 1 else x = s.x end
    if s.y == nil or s.y == 0 then y = 1 else y = s.y end
    local x_is_correct = t.scale.x == x
    local y_is_correct = t.scale.y == y
    assertion.expected_one_value(x_is_correct, "Transform.scale.x", x, t.scale.x)
    assertion.expected_one_value(y_is_correct, "Transform.scale.y", y, t.scale.y)
end

local function test_when_scale_converter()
    for _, case in ipairs(scale_converter_suites) do
        runner.run(case.name, function ()
            scale_converter(case.scale)
        end, true)
    end
end

--#endregion
--#endregion


function Scale.test()
    test_when_scale_converter()
end

return Scale
