local mel = require("mel")

function love.load()
    print(mel.name)
    print(mel.version)
    print(mel.author)
    print(mel.description)
    print(type(mel.Vector))
end