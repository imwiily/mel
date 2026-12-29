local VectorUnpackTest = {}
local Vector = require("mel.math.vector")

local UnpackTest = {
    { name = "Correct unpacking tests", x = 3, y = 4 },
    { name = "Unpacking tests returning the two zeros", x = 0, y = 0 },
    { name = "Unpacking tests preserving negative signal and zero.", x = -6, y = 0 },
    { name = "Unpacking tests preserving zero and floating point", x = 0, y = 2.25 }
}
local function test_unpack(x, y)
    local v = Vector.new(x, y)
    local lx, ly = v:unpack()
    local x_same = lx == x
    local y_same = ly == y
    assert(x_same, "Error in unpacking Vector | expected: " .. x .. " , received " .. lx)
    assert(y_same, "Error in unpacking Vector | expected: " .. y .. " , received " .. ly)
end
local function test_create_with_unpacking()
    local v = Vector.new(2,3)
    local v1 = Vector.new(v:unpack())
    local x_same = v.x == v1.x
    local y_same = v.y == v1.y
    assert(x_same, "Error in unpacking Vector and use to create another vector | expected: " .. v.x .. " , received " .. v1.x)
    assert(y_same, "Error in unpacking Vector and use to create another vector | expected: " .. v.y .. " , received " .. v1.y)
end

local runner = require("tests.runner")
function VectorUnpackTest.test()
    for _, case in ipairs(UnpackTest) do
        runner.run(case.name, function ()
            test_unpack(case.x, case.y)
        end, true)
    end
    runner.run("Vector construction test using unpacking itself as an argument", test_create_with_unpacking, true)
end

return VectorUnpackTest
