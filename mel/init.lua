-- Mathematics
local Vector = require("mel.math.vector")
-- components
local Transform = require("mel.components.transform")
-- Objects
local GameObject = require("mel.objects.gameobject")
-- Graphics
local SpriteSheet = require("mel.graphics.spritesheet")
-- Renderer
local TilemapRenderer = require("mel.renderer.tilemap_renderer")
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
    SpriteSheet = SpriteSheet,

    -- Objects
    GameObject = GameObject,

    -- Renderer
    TilemapRenderer = TilemapRenderer
}

return mel
