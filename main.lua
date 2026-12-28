local mel = require("mel")

function love.load()
    local v1 = mel.Vector.new(3, 4)
    local v2 = mel.Vector.new(6, 7)

    print(v1:length(v1))
    print(v2:length(v2))
    print(v1.length == v2.length)
end