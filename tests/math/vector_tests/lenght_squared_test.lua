local LenghtSquaredTest = {}
local Vector = require("mel.math.vector")

local tests = {
    { name = "General test of the function mathematics", v = Vector.new(3, 4), expected = 25},
    { name = "Tests of the length to square with zeroes.", v = Vector.new(0, 0), expected = 0},
    { name = "Tests of the length to square with negative values.", v = Vector.new(-3, -4), expected = 25},
    { name = "Tests of square length with only one value of y", v = Vector.new(0, -7), expected = 49},
    { name = "Tests of square length with only one value of x", v = Vector.new(-2, 0), expected = 4},
    { name = "Tests from length to square with only one floating number", v = Vector.new(0.5, 1.5), expected = 2.5}

}

---@param vector Vector
---@param expected number
local function test_function(vector, expected)
    local lenght = vector:lengthSquared()
    local is_correct = lenght == expected
    assert(is_correct, "Lenght Squared math is incorrect! Expected value: " .. expected .. ", calculated value: " .. lenght)
end

local runner = require("tests.runner")
function LenghtSquaredTest.test()
    for _, case in ipairs(tests) do
        runner.run(case.name,
        function ()
            test_function(case.v, case.expected)
        end, true)
    end
end

return LenghtSquaredTest
