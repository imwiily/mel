local VectorPreservation = {}
local Vector = require("mel.math.vector")


local vector_preservation = "The vectors are not being preserved!"
---comment
---@param vector Vector
---@param x number
---@param y number
local function same_vector(vector, x, y, error_message)
    local same_a = vector.x == x and vector.y == y
    assert(same_a,
    error_message ..
    "\n  Expected: x=" .. x ..  "| y=" .. y ..
    "\n  Recieved: x=" .. tostring(vector.x) .. " | y=" .. tostring(vector.y))
end

local function add_preservation()
    local a = Vector.new(6, -8)
    local b = Vector.new(2, 4)
    local c = a + b
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 2, 4, vector_preservation)
    same_vector(c, 8, -4, "The vectors addition account are wrong!")
end

local function sub_preservation()
    local a = Vector.new(6, -8)
    local b = Vector.new(2, 4)
    local c = a - b
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 2, 4, vector_preservation)
    same_vector(c, 4, -12, "The vectors subtraction account are wrong!")
end

local function unm_preservation()
    local a = Vector.new(6, -8)
    local c = -a
    same_vector(a, 6, -8, vector_preservation)
    same_vector(c, -6, 8, "The vectors negation account are wrong!")
end

local function mul_preservation_with_same_value()
    local a = Vector.new(6, -8)
    local b = 1 * a
    local a_is_b = rawequal(a, b)
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 6, -8, vector_preservation)
    assert(not a_is_b, "Vector multiplication returns the same memory address. \n  Vector 1 Address: ".. tostring(a) .. "\n  Vector 2 address: " .. tostring(b))
end

local function mul_preservation()
    local a = Vector.new(6, -8)
    local b = 2 * a
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 12, -16, "The vectores multiplication account are incorrect!")
end

local function div_preservation_with_same_value()
    local a = Vector.new(6, -8)
    local b = a / 1
    local a_is_b = rawequal(a, b)
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 6, -8, vector_preservation)
    assert(not a_is_b, "Vector division returns the same memory address. \n  Vector 1 Address: ".. tostring(a) .. "\n  Vector 2 address: " .. tostring(b))
end

local function div_preservation()
    local a = Vector.new(6, -8)
    local b = 24 / a
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 4, -3, "The vectores division account are incorrect!")
end

local function vector_plus_vector_preservation()
    local a = Vector.new(6, -8)
    local b = a + a
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 12, -16, "The addition of vector with vector is incorrect!")
end
local function vector_preservation_in_distance()
    local a = Vector.new(6, -8)
    local b = Vector.new(2, 4)
    local _ = a:distance(b)
    same_vector(a, 6, -8, vector_preservation)
    same_vector(b, 2, 4, vector_preservation)
end

local function vector_divided_by_zero_preservation()
    local a = Vector.new(6, -8)
    local division = require("tests.math.vector_tests.arithmetic_operators.division_errors")
    division.test_div_by_zero(a, 0, "Can't divide")
    same_vector(a, 6, -8, vector_preservation)
end

local runner = require("tests.runner")
function VectorPreservation.test()
    runner.run("Vector preservation in addition account.", add_preservation, true)
    runner.run("Vector preservation in subtraction account.", sub_preservation, true)
    runner.run("Vector preservation in negation account.", unm_preservation, true)
    runner.run("Vector preservation in multiplication account return same value.", mul_preservation_with_same_value, true)
    runner.run("Vector preservation in multiplication account.", mul_preservation, true)
    runner.run("Vector preservation in division account return same value.", div_preservation_with_same_value, true)
    runner.run("Vector preservation in division account.", div_preservation, true)
    runner.run("Vector preservation in addition of vector with vector", vector_plus_vector_preservation, true)
    runner.run("Vector preservation in distance method", vector_preservation_in_distance, true)
    runner.run("Vector preservation in division by 0", vector_divided_by_zero_preservation, true)

end

return VectorPreservation
