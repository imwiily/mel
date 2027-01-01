local Constructor = {}

local runner = require("tests.runner")
local assertion = require("tests.assertions")


local function create_transform(a1, a2, a3)
    return require("mel.components.transform").new(a1, a2, a3)
end

--#region Invalid argument in Transform.new()
local vector_for_invalid_arg_test = require("mel.math.vector").new(10,10)
local invalid_argument_suites = {
    {name = "Should return a error when create with: string, number, vector", a1 = "string", a2 = 2, a3 = vector_for_invalid_arg_test},
    {name = "Should return a error when create with: vector, string, vector", a1 = vector_for_invalid_arg_test, a2 = "string", a3 = vector_for_invalid_arg_test},
    {name = "Should return a error when create with: vector, number, string", a1 = vector_for_invalid_arg_test, a2 = 1 , a3 = "string"}
}


local function reject_invalid_args(a1, a2, a3)
    local expected_error = "Invalid Transform construction argument"
    local ok, message = pcall(create_transform, a1, a2, a3)
    assertion.wrong_arg(ok, "Transform.new accepting incorrect types", "vector", "number", "vector",  a1, a2, a3)
    assertion.expected_error(message, expected_error)
end


local function test_when_use_invalid_args()
    for _, case in ipairs(invalid_argument_suites) do
        runner.run(case.name, function ()
            reject_invalid_args(case.a1, case.a2, case.a3)
        end, true)
    end
end

--#endregion

--#region Create Transform without arguments

local function test_when_create_without_param_suite()
    local expected_pos = require("mel.math.vector").new(0, 0)
    local expected_scale = require("mel.math.vector").new(1, 1)
    local expected_rotation = 0
    local transform = require("mel").Transform.new()
    local pos_same = transform.position.x == expected_pos.x and transform.position.y == expected_pos.y
    local rot_same = transform.rotation == expected_rotation
    local scl_same = transform.scale.x == expected_scale.x and transform.scale.y == expected_scale.y
    assertion.expected_vector_values(pos_same, "Transform.position", expected_pos.x, expected_pos.y, transform.position.x, transform.position.y)
    assertion.expected_one_value(rot_same, "Transform.scale", expected_rotation, transform.rotation)
    assertion.expected_vector_values(scl_same, "Transform.rotation", expected_scale.x, expected_scale.y, transform.scale.x, transform.scale.y)
end

local function test_when_create_without_param()
    runner.run("Creating a transform without parameters", test_when_create_without_param_suite, true)
end

--#endregion

--#region Construction test with standard values

local standard_postion = require("mel.math.vector").new(3, -4)
local standard_scale = require("mel.math.vector").new(2, 5)
local vector = require("mel.math.vector")
local standard_values_suite = {
    { name = "All arguments", pos = standard_postion, rot = -.5, scale = standard_scale },
    { name = "Only position", pos = standard_postion, rot = nil, scale = nil },
    { name = "Without scale", pos = standard_postion, rot = 0, scale = nil },
    { name = "Without position", pos = nil, rot = -.5, scale = standard_scale },
    { name = "Without rotation", pos = standard_postion, rot = nil, scale = standard_scale },
    { name = "Only rotation", pos = nil, rot = -.5, scale = nil },
    { name = "Only scale", pos = nil, rot = nil, scale = standard_scale },
    { name = "Nil explicit", pos = nil, rot = nil, scale = nil },
    { name = "Zero, fraction rotation bigger than 2pi", pos = vector.new(0, 1.25), rot = 8.5, scale = vector.new(-2, 0.25) }
}

local function returned_type()
    local mel = require("mel")
    local t = mel.Transform.new()
    local is_transform = getmetatable(t) == mel.Transform
    local pos_is_vector = getmetatable(t.position) == mel.Vector
    local scale_is_vector = getmetatable(t.scale) == mel.Vector
    local rot_is_number = type(t.rotation) == "number"
    assertion.expected_type(is_transform, "Transform metatable.", "Transform", getmetatable(t))
    assertion.expected_type(pos_is_vector, "Transform vector position metatable.", "Vector", getmetatable(t.position))
    assertion.expected_type(scale_is_vector, "Transform vector scale metatable.", "Vector", getmetatable(t.scale))
    assertion.expected_type(rot_is_number, "Transform rotation type.", "number", type(t.rotation))

end

local function same_vec(vec, mustbe)
    return vec.x == mustbe.x and vec.y == mustbe.y
end

local function standard_build(pos, rot, scale)
    local vector = require("mel.math.vector")
    local transform = require("mel.components.transform").new(pos, rot, scale)
    local p, r, s
    if pos == nil then p = vector.new() else p = pos end
    if rot == nil then r = 0 else r = rot end
    if scale == nil then s = vector.new(1, 1) else s = scale end
    local same_pos = same_vec(transform.position, p)
    local same_rot = transform.rotation == r
    local same_scale = same_vec(transform.scale, s)
    assertion.expected_vector_values(same_pos, "Transform.position", p.x, p.y, transform.position.x, transform.position.y)
    assertion.expected_one_value(same_rot,"Transform.rotation", r, transform.rotation)
    assertion.expected_vector_values(same_scale, "Transform.scale", s.x, s.y, transform.scale.x, transform.scale.y)
end

local function test_with_standard_parameters()
    for _, case in ipairs(standard_values_suite) do
        runner.run("Creation with standard values: "..case.name, function ()
            standard_build(case.pos, case.rot, case.scale)
        end, true)
    end
    runner.run("Verify the metatable of Transform", returned_type, true)
end

--#endregion

function Constructor.test()
    test_when_use_invalid_args()
    test_when_create_without_param()
    test_with_standard_parameters()
end

return Constructor
