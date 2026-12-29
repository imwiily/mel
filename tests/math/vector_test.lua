local Vector = require("mel.math.vector")

local VectorTest = {}

local function test_length()
    local length = require("tests.math.vector_tests.function.lenght_test")
    length.test()
end

local function test_creation()
    local creation = require("tests.math.vector_tests.function.creation_tests")
    creation.test()
end

local function test_clone()
    local clone = require("tests.math.vector_tests.function.clone_test")
    clone.test()
end
local function test_unpack()
    local unpack = require("tests.math.vector_tests.function.unpack_test")
    unpack.test()
end

local function test_length_squared()
    local lenght_squared = require("tests.math.vector_tests.function.lenght_squared_test")
    lenght_squared.test()
end

local function test_distance()
    local distance = require("tests.math.vector_tests.function.distance_tests")
    distance.test()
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
    local vector = Vector.new(4, 5)
    local number = 3

    local expected_vector_x = 12
    local expected_vector_y = 15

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

local function test_division()
    local test_division = require("tests.math.vector_tests.function.division_test")
    test_division.test()
end

local runner = require("tests.runner")

function VectorTest.test()
    print("Vector creation system tests")
    test_creation()
    print("Tests of the mathematics behind vector length squared")
    test_length_squared()
    print("Tests of the mathematics behind vector length")
    test_length()
    print("Tests on the vector cloning function")
    test_clone()
    print("Tests on the vector unpacking system")
    test_unpack()
    print("Tests on the mathematics behind vector distance")
    test_distance()

    runner.run("Tests of the mathematics of the vector addition system", test_add)
    runner.run("Tests of the mathematics of the vector subtraction system", test_sub)
    runner.run("Tests of the mathematics of the vector multiply system", test_mul)
    print("Tests of the mathematics of the vector division system")
    test_division()
    runner.status()
end

return VectorTest
