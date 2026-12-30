local TrasnformCreationTest = {}

local test_path = "tests.components.transform_tests.creation_test."
local tests = {
    { name = "Trying to create Transform with invalid args", require(test_path.."creation_invalid_arguments").test },
    { name = "Trying to create Transform with nil values", require(test_path.."creation_with_nil").test},
    { name = "Trying to create Transform without any param", require(test_path.."creation_without_param").test}

}

function TrasnformCreationTest.test()
    for _, test in ipairs(tests) do
        print(test.name)
        test[1]()
    end
end

return TrasnformCreationTest
