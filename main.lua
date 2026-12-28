local mel = require("mel")

function love.load()
    local v1 = mel.Vector.new(3, 4)
    local v2 = mel.Vector.new(6, 8)

    local v3 = v1:clone()

    print(v1:length())
    print(v1:distance(v2))
    print(v3:unpack())
    print(v1 == v3)

    v3.x = 999

    print(v1.x)
    print(v3.x)
    print(v1:lengthSquared()) -- 25
end