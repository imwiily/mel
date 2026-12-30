local RESET = "\27[0m"
local VERMELHO = "\27[31m"
local VERDE = "\27[32m"


local Runner = {}

local passed = 0
local succeeds = 0
local fails = 0
function Runner.run(name, test_function, subrun)
    local prefix = " "
    if subrun == true then prefix = "    L" else prefix = " " end
    local ok, message = pcall(test_function)
    if ok then
        print(VERDE .. prefix .."[PASS] " .. name .. RESET)
        succeeds = succeeds + 1
    else
        print(VERMELHO .. prefix .. "[FAIL] " .. name .. RESET)
        print(VERMELHO .. prefix .. " Error message:" .. message .. RESET)
        fails = fails + 1
    end
    passed = passed + 1
end

function Runner.status()
    print("TOTAL: " .. passed .. " | SUCCEED: " .. succeeds .. " | FAILED: " .. fails)
end

function Runner.expected_vector_values(boolean, error_message, expected_x, expected_y, x, y)
    assert(boolean, error_message .. "\n" ..
    " Expected value: x = "..expected_x.. "y = "..expected_y.. "\n"..
    " Returned value: x = "..tostring(x).. "y = "..tostring(y))
end

function Runner.expected_one_value(boolean, error_message, expected_x, x)
    assert(boolean, error_message .. "\n" ..
    " Expected value: "..expected_x.. "\n"..
    " Returned value: "..tostring(x))
end
return Runner
