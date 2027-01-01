local Vector = require("mel.math.vector")
local Transform = require("mel.components.transform")
-- Graphics
local SpriteSheet = require("mel.graphics.spritesheet")

local mel = {
    name = "Mel",
    version = "0.1.0-dev",
    author = "imwiily",
    description = "Made with Lua and LÖVE",

    -- Mathematics
    Vector = Vector,

    -- Components
    Transform = Transform,

    -- Graphics
    SpriteSheet = SpriteSheet
}

return mel
