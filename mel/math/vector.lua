local Vector = {}


function Vector.new(x, y)
    if x == nil then x = 0 end
    if y == nil then y = 0 end
    local vector = {
        x = x,
        y = y
    }
    return vector
end

return Vector