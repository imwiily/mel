local TrasnformCreationTest = {}

local test_path = "tests.components.transform_tests.creation_test."
local tests = {
    require(test_path.."creation_invalid_arguments").test,
    require(test_path.."creation_with_nil").test,
    require(test_path.."creation_without_param").test
}

function TrasnformCreationTest.test()
    for _, test in ipairs(tests) do
        test()
    end
end

return TrasnformCreationTest
