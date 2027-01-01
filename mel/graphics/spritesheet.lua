---@class SpriteSheet
local SpriteSheet = {}

SpriteSheet.__index = SpriteSheet

local function quad_is_empty(data, quad)
    local x, y, width, height = quad:getViewport()
    for x = 0, x + height - 1, 1 do
        for y = 0, y + width - 1, 1 do
            local _, _, _, a = data:getPixel(x, y)
            if a ~= 0 then  return true end
        end
    end
    return false
end

---@param image_path string.buffer Love image with filter aplied
---@param tile_width number
---@param tile_height number
---@return table
function SpriteSheet.Slice(image_path, tile_width, tile_height)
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
            local is_empty = quad_is_empty(data, quad)
            if not is_empty then
                table.insert(quads, quad)
            end
        end
    end
    return quads
end

return SpriteSheet
