local CreateWithoutParam = {}

local function creation_without_param()
    local expected_pos = require("mel.math.vector").new(0, 0)
    local expected_scale = require("mel.math.vector").new(1, 1)
    local expected_rotation = 0
    local transform = require("mel").Transform.new()
    local pos_same = transform.position.x == expected_pos.x and transform.position.y == expected_pos.y
    local rot_same = transform.rotation == expected_rotation
    local scl_same = transform.scale.x == expected_scale.x and transform.scale.y == expected_scale.y
    assert(pos_same, "Different position when creating without parameters")
    assert(rot_same, "Different rotation when creating without parameters")
    assert(scl_same, "Different scale when creating without parameters")
end

local runner = require("tests.runner")
function CreateWithoutParam.test()
    runner.run("Creating a transform without parameters", creation_without_param)
end

return CreateWithoutParam
