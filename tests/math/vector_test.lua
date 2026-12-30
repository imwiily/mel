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
    local add = require("tests.math.vector_tests.arithmetic_operators.addition")
    add.test()
end

local function test_sub()
    local subtraction = require("tests.math.vector_tests.arithmetic_operators.subtraction")
    subtraction.test()
end

local function test_unm()
    local unm = require("tests.math.vector_tests.arithmetic_operators.negation")
    unm.test()
end

local function test_mul()
    local multiply = require("tests.math.vector_tests.arithmetic_operators.multiply")
    multiply.test()
end

local function test_mul_errors()
    local multiply_error = require("tests.math.vector_tests.arithmetic_operators.multiply_errors")
    multiply_error.test()
end

local function test_division()
    local test_division = require("tests.math.vector_tests.arithmetic_operators.division")
    test_division.test()
end

local function test_division_errors()
    local test_division_error = require("tests.math.vector_tests.arithmetic_operators.division_errors")
    test_division_error.test()
end

local function test_preservation()
    local preservation = require("tests.math.vector_tests.preservation")
    preservation.test()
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
    -- Only Vector + Vector tests
    print("Tests of the mathematics of the vector addition system")
    test_add()
    -- Only Vector - Vector tests
    print("Tests of the mathematics of the vector subtraction system")
    test_sub()
    print("Tests of mathematic negation of the vector system")
    test_unm()
    print("Tests of the mathematics of the vector multiply system")
    test_mul()
    print("Tests of the multiply error in vector system")
    test_mul_errors()
    print("Tests of the mathematics of the vector division system")
    test_division()
    print("Tests of the division error in vector system")
    test_division_errors()
    print("Tests in preservation of the vector")
    test_preservation()
    runner.status()
end

return VectorTest
