local Independence = {}

local runner = require("tests.runner")
local assertion = require("tests.assertions")
local mel = require("mel")

--#region Two standard creations

local function compare_transform_values(p, r, s, ep_x, ep_y, er, es_x, es_y)
    local pos, rot, scale
    pos = p.x == ep_x and p.y == ep_y
    rot = r == er
    scale = s.x == es_x and s.y == es_y
    return pos, rot, scale
end

local function two_standard_creations()

    local a = mel.Transform.new()
    local b = mel.Transform.new()
    b.position.x, b.position.y = 50, 24
    b.rotation = 23
    b.scale.x, b.scale.y = 14, 56
    local a_pos, a_r, a_scale = compare_transform_values(a.position, a.rotation, a.scale, 0, 0, 0, 1, 1)
    local b_pos, b_r, b_scale = compare_transform_values(b.position, b.rotation, b.scale, 50, 24, 23, 14, 56)
    local a_is_same = (a_pos and 0 or 1) + (a_r and 0 or 1) + (a_scale and 0 or 1)
    local b_is_same = (b_pos and 0 or 1) + (b_r and 0 or 1) + (b_scale and 0 or 1)
    assertion.expected_transform_values(a_is_same == 0, "Transform different", 0, 0, 0, 1, 1, a.position.x, a.position.y, a.rotation, a.scale.x, a.scale.y)
    assertion.expected_transform_values(b_is_same == 0, "Transform different", 50, 24, 23, 14, 56, b.position.x, b.position.y, b.rotation, b.scale.x, b.scale.y)
end

--#endregion



function Independence.test()
    runner.run("Check Independent Transform.", two_standard_creations, true)
end

return Independence
