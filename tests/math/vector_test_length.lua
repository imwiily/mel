local LengthTest = {}

local Vector = require("mel.math.vector")

local data_test = {
    { name = "common_length_case", x = 6, y = 8, expected = 10 },
    { name = "zero_length_case", x = 0, y = 0, expected = 0 },
    { name = "x_zero_length_case", x = 5, y = 0, expected = 5 },
    { name = "y_zero_length_case", x = 0, y = 5, expected = 5 },
    { name = "x_negative_length_case", x = -6, y = 8, expected = 10 },
    { name = "y_negative_length_case", x = 6, y = -8, expected = 10 },
    { name = "y_negative_zero_length_case", x = 0, y = -5, expected = 5 },
    { name = "x_negative_zero_length_case", x = -5, y = 0, expected = 5 } 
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
    print("test: " .. name .. " passed")
end

function LengthTest.test()
    for _, case in ipairs(data_test) do
        function_test(case.name, case.x, case.y, case.expected)
    end
end

return LengthTest