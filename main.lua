local mel = require("mel")

function love.load()
    local v1 = mel.Vector.new(10, 20)
    local v2 = mel.Vector.new(10, 20)
    v2.x = 100
    print(v1.x, v1.y)
    print(v2.x, v2.y)
    print(v1 == v2)
end