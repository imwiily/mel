local CreateWithInvalidArgs = {}

local vector = require("mel.math.vector").new(10,10)
local invalid_argument_test = {
    {name = "Trying to construct Transform with String, number, vector", a1 = "string", a2 = 2, a3 = vector},
    {name = "Trying to construct Transform with vector, number, vector", a1 = vector, a2 = 1, a3 = vector},
    {name = "Trying to construct Transform with vector, string, vector", a1 = vector, a2 = "string", a3 = vector},
    {name = "Trying to construct Transform with vector, number, string", a1 = vector, a2 = 1 , a3 = "string"}
}
local function invalid_arguments(a1, a2, a3)
    return require("mel.components.transform").new(a1, a2, a3)
end
local function validation_tests(a1, a2, a3)
    local expected_error = "Invalid Transform construction argument"
    local ok, message = pcall(invalid_arguments, a1, a2, a3)
    assert(not ok, "Error in Transform.new, accepting incorrect types \n" ..
        "Expected: arg#1 = vector, arg#2 = number, arg#3 = vector\n" ..
        "Recieved: arg#1 =" .. type(a1) .. ", arg#2 = ".. type(a2) .. "arg#3 = " .. type(a3))
    assert(string.find(message, expected_error, 1, true), "unexpected error: " .. tostring(message))
end

local runner = require("tests.runner")
function CreateWithInvalidArgs.test()
    for _, case in ipairs(invalid_argument_test) do
        runner.run(case.name, function ()
            validation_tests(case.a1, case.a2, case.a3)
        end)
    end
end

return CreateWithInvalidArgs
