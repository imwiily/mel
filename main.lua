local runner = require("tests.runner")
local VectorTest = require("tests.math.vector_test")
local IntegrationTest = require("tests.integration_test")
local TransformTest = require("tests.components.transform.init")

local mel = require("mel")
function love.load()
    VectorTest.test()
    IntegrationTest.test()
    TransformTest.test()
    runner.status()
end
