local GameObject = {}

local mel_transform = require("mel.components.transform")

GameObject.__index = GameObject

---param transform? Transform
function GameObject.new(local_transform)
    local transform
    if local_transform == nil then
        transform = mel_transform.new()
    else transform = local_transform:clone()
    end
    local gameObject = {
        transform = transform,
        components = {}
    }

    setmetatable(gameObject, GameObject)
    return gameObject
end

return GameObject
