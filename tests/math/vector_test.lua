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
    -- do the math
    local length = math.sqrt(x * x + y * y)
    local vector = Vector.new(x, y)
    -- do vector length
    local vector_length = vector:length()
    -- compare both values
    local result_is_correct = vector_length == length
    assert(result_is_correct, "the length function is return a incorret value. Expected: " .. tostring(length) .. " , returning " .. tostring(vector_length))

end

function VectorTest.test()
    test_inverted_argument_in_new()
    test_length()
end

return VectorTest