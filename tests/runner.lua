local RESET = "\27[0m"
local VERMELHO = "\27[31m"
local VERDE = "\27[32m"


local Runner = {}

function Runner.run(name, test_function)
    local ok, message = pcall(name, test_function)
    if not ok then print(VERDE .. "[PASS] " .. name .. RESET)
    else print(VERMELHO .. "[FAIL]" .. name .. RESET) end
end
function Runner.subrun(name, test_function)
    local ok, message = pcall(name, test_function)
    if not ok then print(VERDE .. "     L[PASS] " .. name .. RESET)
    else print(VERMELHO .. "    L[FAIL]" .. name .. RESET) end
end
return Runner