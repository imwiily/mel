local Vector = require("mel.math.vector")

local VectorTest = {}

local function test_inverted_argument_in_new()
    local x, y = 10, 20
    local v = Vector.new(x,y)
    local v_is_vector = getmetatable(v) == Vector
    assert(v_is_vector, "The vector created is not a MEL Vector")
    local vx_is_x = v.x == x
    local vy_is_y = v.y == y
    assert(vx_is_x, "x value expected: ".. tostring(x) .. " | x received: " .. tostring(v.x))
    assert(vy_is_y, "y value expected: ".. tostring(y) .. " | y received: " .. tostring(v.y))
end

local function test_length()
    local x, y = 6, 8
    -- expected value
    local length = 10
    local vector = Vector.new(x, y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "the length function is return a incorret value. Expected: " .. tostring(length) .. " , returning " .. tostring(vector_length))

end

local function test_add()
    -- vector 1 
    local v1x, v1y = 1, 2
    local v1 = Vector.new(v1x, v1y)
    -- vector 2
    local v2x, v2y = 10, 20
    local v2 = Vector.new(v2x, v2y)
    -- correct vector account
    local x_sum, y_sum = 11, 22

    local vector_sum = v1 + v2

    local correct_x, correct_y = vector_sum.x == x_sum, vector_sum.y == y_sum
    assert(correct_x, "The sum of vector x is incorrect! expected: " .. tostring(x_sum) .. " | returning: " .. tostring(vector_sum.x))
    assert(correct_y, "The sum of vector y is incorrect! expected: " .. tostring(y_sum) .. " | returning: " .. tostring(vector_sum.y))
end

local function test_sub()
    -- vector 1 
    local v1x, v1y = 5, 6
    local v1 = Vector.new(v1x, v1y)
    -- vector 2
    local v2x, v2y = 2, 1
    local v2 = Vector.new(v2x, v2y)
    -- correct vector account
    local x_sub, y_sub = 3, 5

    local vector_sub = v1 - v2

    local correct_x, correct_y = vector_sub.x == x_sub, vector_sub.y == y_sub
    assert(correct_x, "The sub of vector x is incorrect! expected: " .. tostring(x_sub) .. " | returning: " .. tostring(vector_sub.x))
    assert(correct_y, "The sub of vector y is incorrect! expected: " .. tostring(y_sub) .. " | returning: " .. tostring(vector_sub.y))
end

local function test_mul()
    local vector = Vector.new(4, 3)
    local number = 3

    local expected_vector_x = 12
    local expected_vector_y = 9

    local vector_mul = vector * number
    local vector_mul_inverse = number * vector
    -- normal
    local x_and_y_multiply_correct = vector_mul.x == expected_vector_x and vector_mul.y == expected_vector_y
    assert(x_and_y_multiply_correct, "Vector multiply function is not working correctly!" .. 
    " Expected: x = " .. expected_vector_x .. ", y = " .. expected_vector_y .. 
    " Returned x = " .. tostring(vector_mul.x) .. ", y = " .. tostring(vector_mul.y))
    -- inverse
    local x_and_y_multiply_correct_inverse = vector_mul_inverse.x == expected_vector_x and vector_mul_inverse.y == expected_vector_y
    assert(x_and_y_multiply_correct_inverse, "Vector multiply inverted function is not working correctly!" .. 
    " Expected: x = " .. expected_vector_x .. ", y = " .. expected_vector_y .. 
    " Returned x = " .. tostring(vector_mul_inverse.x) .. ", y = " .. tostring(vector_mul_inverse.y))
end

function VectorTest.test()
    test_inverted_argument_in_new()
    test_length()
    test_add()
    test_sub()
    test_mul()
    print("Vector tests passed")
end

return VectorTest