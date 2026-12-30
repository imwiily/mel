local Vector = require("mel.math.vector")
local Transform = require("mel.components.transform")

local mel = {
    name = "Mel",
    version = "0.1.0-dev",
    author = "imwiily",
    description = "Made with Lua and LÖVE",

    -- Vector
    Vector = Vector,
    Transform = Transform
}

return mel
