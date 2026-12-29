local LengthTest = {}

local Vector = require("mel.math.vector")

local data_test = {
    { name = "Testing the standard mathematics of function", x = 6, y = 8, expected = 10 },
    { name = "Testing the length on a zero vector", x = 0, y = 0, expected = 0 },
    { name = "Testing the length in a vector with y zero", x = 5, y = 0, expected = 5 },
    { name = "Testing the length in a vector with  zero", x = 0, y = 5, expected = 5 },
    { name = "Testing the length on a x-negative vector", x = -6, y = 8, expected = 10 },
    { name = "Testing the length on a y-negative vector", x = 6, y = -8, expected = 10 },
    { name = "Testing the length in a vector with y negative and x zero", x = 0, y = -5, expected = 5 },
    { name = "Testing the length in a vector with x negative and y zero", x = -5, y = 0, expected = 5 } 
}

local function function_test(name ,x, y, expected)
    -- expected value
    local vector = Vector.new(x, y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == expected
    assert(result_is_correct, "Error in " .. name .. " test. " .. 
    "Expected: " .. tostring(expected) .. " , returning " .. tostring(vector_length))
end

local runner = require("tests.runner")
function LengthTest.test()
    for _, case in ipairs(data_test) do
        runner.run(case.name, 
        function ()
            function_test(case.name, case.x, case.y, case.expected)
        end,
        true)
        
    end
end

return LengthTest