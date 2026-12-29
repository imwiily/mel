local LenghtTest = {}

local Vector = require("mel.math.vector")

local function common_length_case()
    local x, y = 6, 8
    -- expected value
    local length = 10
    local vector = Vector.new(x, y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "Error in common_length_case test. " .. 
    "Expected: " .. tostring(length) .. " , returning " .. tostring(vector_length))
end

local function zero_length_case()
    local x, y = 0, 0
    -- expected value
    local length = 0
    local vector = Vector.new(x,y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "Error in zero_length_case test. " .. 
    "Expected: " .. length .. ", returning: " .. tostring(vector_length))
end

local function x_zero_length_case()
    local x, y = 0, 5
    -- expected value
    local length = 5
    local vector = Vector.new(x,y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "Error in x_zero_length_case test. " .. 
    "Expected: " .. length .. ", returning: " .. tostring(vector_length))
end
local function y_zero_length_case()
    local x, y = 5, 0
    -- expected value
    local length = 5
    local vector = Vector.new(x,y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "Error in y_zero_length_case test. " .. 
    "Expected: " .. length .. ", returning: " .. tostring(vector_length))
end

local function x_negative_length_case()
    local x, y = -6, 8
    -- expected value
    local length = 10
    local vector = Vector.new(x,y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "Error in x_negative_length_case test. " .. 
    "Expected: " .. length .. ", returning: " .. tostring(vector_length))
end

local function y_negative_length_case()
    local x, y = 6, -8
    -- expected value
    local length = 10
    local vector = Vector.new(x,y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "Error in y_negative_length_case test. " .. 
    "Expected: " .. length .. ", returning: " .. tostring(vector_length))
end

function LenghtTest.test()
    common_length_case()
    zero_length_case()
    x_zero_length_case()
    y_zero_length_case()
    x_negative_length_case()
    y_negative_length_case()
end

return LenghtTest