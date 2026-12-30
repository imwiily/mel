local VectorTest = require("tests.math.vector_test")
local IntegrationTest = require("tests.integration_test")

function love.load()
    VectorTest.test()
    IntegrationTest.test()
end
