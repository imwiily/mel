local CreationWithNil = {}
local runner = require("tests.runner")

local vector = require("mel.math.vector")
local transform = require("mel.components.transform")

local without_some_nil_param_test = {
    { name = "Without pos", pos = nil, rot = 0, scale = vector.new(1, 1) },
    { name = "Without scale", pos = vector.new(1, 1), rot = 5, scale = nil },
    { name = "Without rot", pos = vector.new(1, 1), rot = nil, scale = vector.new(1, 1) },
    { name = "Without pos and scale", pos = nil, rot = 0, scale = nil },
    { name = "Without rot and pos", pos = nil, rot = nil, scale = vector.new(1, 1) }
}

local function validate(value, param)
    if type(value) == "number" then
        return value == param
    end
    if getmetatable(value) == require("mel").Vector then
        local x = value.x == param.x
        local y = value.y == param.y
        return x, y
    end
end

local function converting_types(pos, rot, scale)
    local new_pos, new_rot, new_scale
    if pos == nil then
        new_pos = vector.new()
    else new_pos = pos
    end

    if rot == nil then
        new_rot = 0
    else new_rot = rot
    end
    if scale == nil then
        new_scale = vector.new(1,1)
    else new_scale = scale
    end
    return new_pos, new_rot, new_scale
end

local function running_test(pos, rot, scale)
    local t = transform.new(pos, rot, scale)
    local test_pos, test_rot, test_scale = converting_types(pos, rot, scale)
    local same_pos = validate(t.position, test_pos)
    local same_rot = validate(t.rotation, test_rot)
    local same_scl = validate(t.scale, test_scale)
    runner.expected_vector_values(
        same_pos,
        "The transform position is not the same as the vector used in construction!",
        test_pos.x,
        test_pos.y,
        t.position.x,
        t.position.y)
    runner.expected_one_value(
        same_rot,
        "The transform rotation is not the same as the number used in construction!",
        test_rot,
        t.rotation)
    runner.expected_vector_values(
        same_scl,
        "The transform scale is not the same as the vector used in construction!",
        test_scale.x,
        test_scale.y,
        t.scale.x,
        t.scale.y)
end

function CreationWithNil.test()
    for _, case in ipairs(without_some_nil_param_test) do
        runner.run(case.name,
        function ()
            running_test(case.pos, case.rot, case.scale)
        end,
        true)
    end
end

return CreationWithNil
