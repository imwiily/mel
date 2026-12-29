local mel = require("mel")

function love.load()
    local v1 = mel.Vector.new(10, 20)
    local v2 = mel.Vector.new(30, 40)

    local v3 = v1 + v2
    local v4 = v1 - v2
    local v5 = -v1

    print(v3:unpack())
    print(v4:unpack())
    print(v5:unpack())

    print(v1:unpack())
    print(v2:unpack())
end