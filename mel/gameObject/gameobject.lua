local GameObject = {}

local mel = require("mel")

GameObject.__index = GameObject

---param transform? Transform
function GameObject.new(local_transform)
    local transform
    if local_transform == nil then
        transform = mel.Transform.new()
    else transform = local_transform
    end
    local gameObject = {
        transform = transform,
        components = {}
    }

    setmetatable(gameObject, GameObject)
    return gameObject
end

return GameObject
