local Vector = require("mel.math.vector")

local VectorTest = {}

local function test_inverted_argument_in_new()
    local x = 10
    local y = 20
    local v = Vector.new(x,y)
    local v_is_vector = getmetatable(v) == Vector
    assert(v_is_vector, "The vector created is not a MEL Vector")
    local vx_is_x = v.x == x
    local vy_is_y = v.y == y
    assert(vx_is_x, "x value expected: ".. tostring(x) .. " | x received: " .. tostring(v.x))
    assert(vy_is_y, "y value expected: ".. tostring(y) .. " | y received: " .. tostring(v.y))
end

function VectorTest.test()
    test_inverted_argument_in_new()
end

return VectorTest