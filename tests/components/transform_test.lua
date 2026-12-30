local TrasnformTest = {}

local function creation_test()
    local creation = require("tests.components.transform_tests.creation_test")
    creation.test()
end

function TrasnformTest.test()
    creation_test()
end

return TrasnformTest
