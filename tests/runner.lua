local RESET = "\27[0m"
local VERMELHO = "\27[31m"
local VERDE = "\27[32m"


local Runner = {}
local passed = 0
local succeeds = 0
local fails = 0
function Runner.run(name, test_function)
    local ok, message = pcall(test_function)
    if ok then 
        print(VERDE .. "[PASS] " .. name .. RESET)
        succeeds = succeeds + 1
    else 
        print(VERMELHO .. "[FAIL]" .. name .. RESET) 
        print(VERMELHO .. "Error message:" .. message .. RESET)
        fails = fails + 1
    end
    passed = passed + 1
end
function Runner.subrun(name, test_function)
    local ok, message = pcall(test_function)
    if ok then 
        print(VERDE .. "     L[PASS] " .. name .. RESET)
        succeeds = succeeds + 1
    else 
        print(VERMELHO .. "    L[FAIL]" .. name .. RESET) 
        print(VERMELHO .. "Error message:" .. message .. RESET)
        fails = fails + 1
    end
    passed = passed + 1
end

function Runner.status()
    print("TOTAL: " .. passed .. " | PASSED: " .. succeeds .. " | FAILED: " .. fails)
end
return Runner