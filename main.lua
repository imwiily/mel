local mel = require("mel")
local VectorTest = require("tests.math.vector_test")

function love.load()
    VectorTest.test()
end