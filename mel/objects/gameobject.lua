---@class GameObject
---@field transform Transform
---@field components {}
local GameObject = {}

local mel_transform = require("mel.components.transform")

GameObject.__index = GameObject

---@param transform? Transform
function GameObject.new(transform)
    local t
    if transform == nil then
        t = mel_transform.new()
    else t = transform:clone()
    end
    local gameObject = {
        transform = t,
        components = {}
    }

    setmetatable(gameObject, GameObject)
    return gameObject
end
--#region Get Component
---# Find component by name
local function find_component_by_name(go, name)
    for index, _ in pairs(go.components) do
        if index == name then
            return true
        end
    end
    return false
end

---comment
---@param name string
---@return any
function GameObject:getComponent(name)
    local existe = find_component_by_name(self, name)
    if existe then
        return self.components[name]
    else return nil end
end
--#endregion

--#region Create Component

---# Create Component
local function create_component(component)
    return { component = component }
end

function GameObject:addComponent(name, component)
    if find_component_by_name(self, name) then error("There is already a component with this name.", 2)
    else
        local c = create_component(component)
        self.components[name] = component
    end
end

--#endregion

return GameObject
