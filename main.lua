local mel = require("mel")

function love.load()
    local v1 = mel.Vector.new(10, 20)

    local v2 = v1 * 2
    local v3 = 2 * v1
    local v4 = v1 * 0.5
    local v5 = -2 * v1

    print(v2:unpack())
    print(v3:unpack())
    print(v4:unpack())
    print(v5:unpack())
    print(v1:unpack())
end