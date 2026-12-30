local VectorMultiplyErrors = {}
local Vector = require("mel.math.vector")

local v = Vector.new(1, 2)
local tests = {
    { name = "Multiplication error: impossible with string", left = v, right = "2", error = "not a number" },
    { name = "Multiplication error: impossible with boolean", left = v, right = true, error = "not a number" },
    { name = "Multiplication error: impossible with nil", left = v, right = nil, error = "not a number" },
    { name = "Multiplication error: impossible with table", left = v, right = {}, error = "not a number" },
    { name = "Multiplication error: impossible with vector", left = v, right = Vector.new(3,4), error = "not a number" },
    { name = "Multiplication error: impossible with string", left = "abc", right = v, error = "not a vector" }
}

local function multiply(left, right)
    return left * right
end

local function test_mul(left, right, error)
    local ok, message = pcall(multiply, left, right)
    assert(not ok, "Error in multiply by zero! " .. "Expected error: " .. error .. " | Actual error: " .. tostring(message))
    assert(string.find(message, error, 1, true), "unexpected error: " .. tostring(message))
end

local runner = require("tests.runner")
function VectorMultiplyErrors.test()
    for _, case in ipairs(tests) do
        runner.run(
            case.name,
            function ()
                test_mul(case.left, case.right, case.error)
            end,
            true
        )
    end
end

return VectorMultiplyErrors
