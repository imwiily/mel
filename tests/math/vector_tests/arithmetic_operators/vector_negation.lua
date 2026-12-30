local VectorNegation = {}
local Vector = require("mel.math.vector")

local tests = {
    { name = "Denial tests with standard values", v = Vector.new(3, 4), v_expected = Vector.new(-3, -4) },
    { name = "Denial tests with mixed signals", v = Vector.new(-2, 7), v_expected = Vector.new(2, -7) },
    { name = "Zero vector denial tests", v = Vector.new(), v_expected = Vector.new(0, 0) },
    { name = "Negation tests with null axis preservation", v = Vector.new(0, -0.5), v_expected = Vector.new(0, 0.5) },
}

---@param v Vector
---@param v_expected Vector
local function test_negation(v, v_expected)
    local other = -v
    local expected_x = other.x == v_expected.x
    local expected_y = other.y == v_expected.y
    assert(expected_x, "Error in negation vector system! Expected: " .. v_expected.x .. ", calculated: " .. other.x)
    assert(expected_y, "Error in negation vector system! Expected: " .. v_expected.y .. ", calculated: " .. other.y)
end

local function test_recovery_value()
    local v = Vector.new(2, -5)
    local other = -(-v)
    local expected_x = other.x == v.x
    local expected_y = other.y == v.y
    assert(expected_x, "Error in negation vector system! Expected x: " .. v.x .. ", calculated: " .. other.x)
    assert(expected_y, "Error in negation vector system! Expected y: " .. v.y .. ", calculated: " .. other.y)
end

local runner = require("tests.runner")
function VectorNegation.test()
    for _, case in ipairs(tests) do
        runner.run(
            case.name,
            function ()
                test_negation(case.v, case.v_expected)
            end,
            true
        )
    end
    runner.run("Denial tests attempting to reverse a negative vector. Literally: -(-Vector(2, -5))", test_recovery_value, true)
end

return VectorNegation
