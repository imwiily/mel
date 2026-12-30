local IntegrationTest = {}


-- · `require("mel").Vector` → `Mesmo módulo de mel.math.vector`

local function same_module_test()
    local mel = require("mel")
    local vector_path = require("mel.math.vector")
    assert(rawequal(mel.Vector, vector_path), "mel.Vector is not the same as vector module")
end

local function calling_method_by_require()
    local lenght = require("mel").Vector.new(3, 4):length()
    assert(lenght == 5, "Can't acess by public door, expected: 5, received: " .. tostring(lenght))
end

local function method_after_sum()
    local vector = require("mel.math.vector")
    local sum = (vector.new(1, 2) + vector.new(2, 2)):length()
    assert(sum == 5, "Can't use method after sum, expected: 5, received: " .. tostring(sum))
end

local function combine_math_operators()
    local vector = require("mel.math.vector")
    local result = (vector.new(2, 3) + vector.new(1, 1)) * 2 - vector.new(1, 2)
    local result_is_correct = result.x == 5 and result.y == 6
    assert(result_is_correct, "Can't combine operators math, expected: (5, 6), received: (" .. tostring(result.x) .. ", " .. tostring(result.y) .. ")")
end

local runner = require("tests.runner")
function IntegrationTest.test()
    print("MEL integration tests")
    runner.run("Verified parity of modules", same_module_test, true)
    runner.run("Verified public door access", calling_method_by_require, true)
    runner.run("Verified method afetr math operators", method_after_sum, true)
    runner.run("Verified combined math operators", combine_math_operators, true)
end

return IntegrationTest
