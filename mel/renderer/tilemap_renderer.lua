local TilemapRenderer = {}

---@param map table Tiled map file
---@param sprites SpriteSheet Sliced tilemap spritesheet
function TilemapRenderer.draw(map, sprites)
    for _, layer in ipairs(map.layers) do
        if layer.type == "tilelayer" and layer.visible then
            local y = 0
            local x = 0
            for _, gid in ipairs(layer.data) do
                if gid ~= 0 then
                    love.graphics.draw(sprites.image, sprites.sprites[gid], x * map.tilewidth, y * map.tileheight)
                end
                x = x + 1
                if x == layer.width then
                    x = 0
                    y = y + 1
                end
            end
        end
    end
end

return TilemapRenderer
