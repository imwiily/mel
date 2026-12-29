local mel = require("mel")
local Vector = mel.Vector

local passed = 0
local failed = 0

local function test(name, callback)
    local success, message = pcall(callback)

    if success then
        print("[PASS] " .. name)
        passed = passed + 1
    else
        print("[FAIL] " .. name)
        print("       " .. tostring(message))
        failed = failed + 1
    end
end

function love.load()
    local v1 = Vector.new(10, 20)
    local v2 = Vector.new(0, 4)
    local v3 = Vector.new(4, 0)
    local v4 = Vector.new(0, 0)

    test("Vector / Scalar", function()
        local result = v1 / 2
        assert(result.x == 5 and result.y == 10)
    end)

    test("Scalar / Vector", function()
        local result = 2 / v1
        assert(result.x == 0.2 and result.y == 0.1)
    end)

    test("Vector / Zero", function()
        local ok = pcall(function()
            return v1 / 0
        end)
        assert(not ok, "Expected division by zero error")
    end)

    test("Zero / Vector", function()
        local result = 0 / v1
        assert(result.x == 0 and result.y == 0)
    end)

    test("Scalar / Vector with zero X", function()
        local ok = pcall(function()
            return 2 / v2
        end)
        assert(not ok, "Expected division by zero error")
    end)

    test("Scalar / Vector with zero Y", function()
        local ok = pcall(function()
            return 2 / v3
        end)
        assert(not ok, "Expected division by zero error")
    end)

    test("Scalar / Zero Vector", function()
        local ok = pcall(function()
            return 2 / v4
        end)
        assert(not ok, "Expected division by zero error")
    end)

    test("Zero Vector / Scalar", function()
        local result = v4 / 2
        assert(result.x == 0 and result.y == 0)
    end)

    test("Negative Scalar", function()
        local result = v1 / -2
        assert(result.x == -5 and result.y == -10)
    end)

    test("Decimal Scalar", function()
        local result = v1 / 0.5
        assert(result.x == 20 and result.y == 40)
    end)

    test("Vector / Vector", function()
        local ok = pcall(function()
            return v1 / v2
        end)
        assert(not ok, "Expected invalid type error")
    end)

    test("Vector / String", function()
        local ok = pcall(function()
            return v1 / "Mel"
        end)
        assert(not ok, "Expected invalid type error")
    end)

    test("Original Vector Preservation", function()
        local result = v1 / 2
        result.x = 999
        assert(v1.x == 10 and v1.y == 20)
    end)

    print("------------------------------")
    print("TOTAL:  " .. (passed + failed))
    print("PASSED: " .. passed)
    print("FAILED: " .. failed)
    print("------------------------------")
end