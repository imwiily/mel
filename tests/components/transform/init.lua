local TransformTest = {}

local path = "tests.components.transform."

local suites = {
    -- { name = "", suite = "" }
    { name = "Constructor", suite = "constructor" },
    { name = "Scale Convereter", suite = "scale"},
    { name = "Independence", suite = "independence" }

}

function TransformTest.test()
    for _, suite in ipairs(suites) do
        print(suite.name)
        require(path..suite.suite).test()
    end
end

return TransformTest
