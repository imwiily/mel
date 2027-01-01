local Assertion = {}

local nb = "\n"
function Assertion.expected_vector_values(boolean, error_message, expected_x, expected_y, x, y)
    assert(boolean, error_message ..nb..
    " Expected value: x = "..expected_x.. " y = "..expected_y..nb..
    " Returned value: x = "..tostring(x).. " y = "..tostring(y))
end

function Assertion.expected_one_value(boolean, error_message, expected_x, x)
    assert(boolean, error_message ..nb..
    " Expected value: "..expected_x..nb..
    " Returned value: "..tostring(x))
end

function Assertion.wrong_arg(boolean, error_message, expected_arg_1, expected_arg_2, expected_arg_3, arg_1, arg_2, arg_3)
    assert(not boolean, error_message.."\n" ..
        "Expected: arg#1 = "..expected_arg_1..", arg#2 = "..expected_arg_2..", arg#3 = "..expected_arg_3..nb..
        "Recieved: arg#1 =" .. type(arg_1) .. ", arg#2 = ".. type(arg_2) .. "arg#3 = " .. type(arg_3))
end

function Assertion.expected_error(message, expected_error)
    assert(string.find(message, expected_error, 1, true), "unexpected error: " .. tostring(message))
end

function Assertion.expected_type(boolean, message, expected_type, returned)
    assert(boolean, message..nb..
        "Expected: "..expected_type..nb..
        "Returned: "..tostring(returned)
    )
end

return Assertion
