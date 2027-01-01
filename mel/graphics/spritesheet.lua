---@class SpriteSheet
---@field image love.Image
---@field sprites love.Quad[]
local SpriteSheet = {}

SpriteSheet.__index = SpriteSheet

local function quad_is_empty(data, quad)
    local x, y, width, height = quad:getViewport()
    local x_size = x + width
    local y_size = y + height
    for x = x, x_size - 1, 1 do
        for y = y, y_size - 1, 1 do
            local _, _, _, a = data:getPixel(x, y)
            if a ~= 0 then  return false end
        end
    end
    return true
end

---@param image_path string
---@param tile_width number
---@param tile_height number
---@param skip_empty? boolean true when you want to keep all tiles empty
---@return SpriteSheet
function SpriteSheet.Slice(image_path, tile_width, tile_height, skip_empty)
    local data = love.image.newImageData(image_path)
    local image = love.graphics.newImage(data)
    image:setFilter("nearest", "nearest")
    local image_width, image_height = image:getDimensions()
    local columns = image_width / tile_width
    local rows = image_height / tile_height
    local quads = {}

    for row = 0, rows - 1 do
        for column = 0, columns - 1 do
            local x = column * tile_width
            local y = row * tile_height
            local quad = love.graphics.newQuad(
            x, y,
            tile_width, tile_height,
            image_width, image_height)
            if skip_empty or skip_empty == nil then
                local is_empty = quad_is_empty(data, quad)
                if not is_empty then
                    table.insert(quads, quad)
                end
            else
                table.insert(quads, quad)

            end

        end
    end
    local spritesheet = {
        image = image,
        sprites = quads
    }
    setmetatable(spritesheet, SpriteSheet)
    return spritesheet
end

return SpriteSheet
