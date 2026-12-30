local VectorDivisionErrors = {}
local Vector = require("mel.math.vector")

local randomTable = {}
local vector = Vector.new(10,20)
local vector_x_zero = Vector.new(0, 20)
local vector_y_zero = Vector.new(10, 0)
local tests = {
    { name = "Testing using string as second argument", left = vector, right = "text", message = "Invalid argument" },
    { name = "Testing using boolean as second argument", left = vector, right = true, message = "Invalid argument" },
    { name = "Testing using table or another vector as second argument", left = vector, right = randomTable, message = "Invalid argument" },
    { name = "Testing trying to divide a vector by 0", left = vector, right = 0, message = "Can't divide" },
    { name = "Testing dividing a zero vector.x by scalar ~= 0", left = 10, right = vector_x_zero, message = "Can't divide" },
    { name = "Testing dividing a zero vector.y by scalar ~= 0", left = 10, right = vector_y_zero, message = "Can't divide" },
    { name = "Testing dividing a vector by nil", left = vector, right = nil, message = "Invalid argument" },
    { name = "Testing dividing a vector with vector", left = vector, right = Vector.new(2, 4), message = "Invalid argument" },
    { name = "Testing dividing a number with a zero vector", left = 10, right = Vector.new(), message = "Can't divide" },
    { name = "Testing dividing a zero with vector", left = 0, right = Vector.new(0,5), message = "Can't divide" },
    { name = "Testing dividing a zero vector with zero", left = Vector.new(0, 0), right = 0, message = "Can't divide" },
    { name = "Testing dividing a string that look like number with vector", left = vector, right = "2", message = "Invalid argument" },
    { name = "Testing dividing a string with vector", left = "abc", right = vector, message = "not a vector" },
}

local function divide(left, number) return left / number end

function VectorDivisionErrors.test_div_by_zero(left, right, error)
    local ok, message = pcall(divide, left, right)
    assert(not ok, "Error in division by zero! " .. "Expected error: " .. error .. " | Actual error: " .. tostring(message))
    assert(string.find(message, error, 1, true), "unexpected error: " .. tostring(message))
end

local runner = require("tests.runner")
function VectorDivisionErrors.test()
    for _, case in ipairs(tests) do
        runner.run(case.name, function ()
            VectorDivisionErrors.test_div_by_zero(case.left, case.right, tostring(case.message))
        end, true)
    end
end

return VectorDivisionErrors
