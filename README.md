# Mel

A small, modular game library for [LÖVE](https://love2d.org/), written in pure Lua.

Mel gives you building blocks and stays out of the way: you keep control of `love.load`, `love.update`, `love.draw`, and the structure of your game.

> **Early development (`0.1.0-dev`).** Mel currently provides 2D vectors. The API may change between versions.

```lua
local position = Vector.new(100, 100)
local velocity = Vector.new(150, 0)

position = position + velocity * dt
```

## Contents

- [Installation](#installation)
- [Quick start](#quick-start)
- [Vector](#vector)
- [Running the tests](#running-the-tests)
- [Project structure](#project-structure)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)

## Installation

Clone the repository:

```bash
git clone https://github.com/imwiily/mel.git
```

Then copy the **inner** `mel/` folder, the one that contains `init.lua`, into your game:

```text
your-game/
├── main.lua
└── mel/
    ├── init.lua
    └── math/
        └── vector.lua
```

Load the whole library, or only the module you need:

```lua
local mel = require("mel")
local Vector = mel.Vector

-- or
local Vector = require("mel.math.vector")
```

Mel has no external dependencies.

## Quick start

A circle that follows the mouse at a constant speed. Save it as `main.lua`:

```lua
local mel = require("mel")
local Vector = mel.Vector

local SPEED = 200 -- pixels per second
local position = Vector.new(400, 300)

function love.update(dt)
    local target = Vector.new(love.mouse.getPosition())
    local path = target - position
    local distance = path:length()

    if distance > 0 then
        -- never step past the target
        local step = math.min(SPEED * dt, distance)
        position = position + path / distance * step
    end
end

function love.draw()
    love.graphics.circle("fill", position.x, position.y, 20)
end
```

## Vector

A 2D vector with two numeric fields, `x` and `y`.

### Creating

`Vector.new(x, y)` returns a new vector. Missing or `nil` arguments become `0`.

```lua
Vector.new(10, 20) -- (10, 20)
Vector.new(5)      -- (5, 0)
Vector.new()       -- (0, 0)
```

### Methods

| Method | Returns | Description |
| --- | --- | --- |
| `v:length()` | `number` | Length of the vector |
| `v:lengthSquared()` | `number` | Length squared; avoids a square root |
| `v:distance(other)` | `number` | Distance between two vectors |
| `v:clone()` | `Vector` | Independent copy |
| `v:unpack()` | `number, number` | `x` and `y` as separate values |

```lua
local a = Vector.new(3, 4)
local b = Vector.new(6, 8)

a:length()        -- 5
a:lengthSquared() -- 25
a:distance(b)     -- 5

local copy = a:clone()
copy.x = 99       -- a.x is still 3

local x, y = a:unpack() -- 3, 4
```

To compare lengths, prefer `lengthSquared()`:

```lua
if velocity:lengthSquared() > MAX_SPEED * MAX_SPEED then
    -- too fast
end
```

### Operators

With `a = Vector.new(10, 20)` and `b = Vector.new(5, 10)`:

| Expression | Result | Operation |
| --- | --- | --- |
| `a + b` | `(15, 30)` | Addition |
| `a - b` | `(5, 10)` | Subtraction |
| `-a` | `(-10, -20)` | Negation |
| `a * 2` or `2 * a` | `(20, 40)` | Scaling |
| `a / 2` | `(5, 10)` | Division by a number |
| `2 / a` | `(0.2, 0.1)` | Number divided by each component |

Every operator returns a new vector and leaves its operands unchanged.

`==` still compares references, not values: two vectors with the same `x` and `y` are not equal. Value equality is on the [roadmap](#roadmap).

### Errors

Multiplication and division check their operands and raise an error when they are invalid:

| Expression | Why it fails |
| --- | --- |
| `v * "2"`, `v / "2"` | Strings are never converted to numbers |
| `v * nil`, `v / nil` | Missing operand |
| `v * v`, `v / v` | Vectors can only be scaled by a number |
| `v / 0` | Division by zero |
| `2 / Vector.new(0, 5)` | One component is zero |

Dividing by zero is an error on purpose. Plain Lua would return `inf`, which can send an object off the screen with no warning.

`Vector.new`, `+`, `-` and `distance` do not validate their arguments yet.

## Running the tests

This repository is itself a LÖVE project that runs the test suite. From its root:

```bash
love .
```

On macOS, if `love` is not on your `PATH`:

```bash
/Applications/love.app/Contents/MacOS/love .
```

Results are printed to the terminal, followed by a summary with the total, passed and failed counts. A failing test does not stop the others.

### Adding a test

Tests are plain functions that use `assert`. Pass them to the runner:

```lua
local Vector = require("mel.math.vector")
local runner = require("tests.runner")

runner.run("length of (3, 4)", function()
    local length = Vector.new(3, 4):length()
    assert(length == 5, "expected 5, received " .. tostring(length))
end)
```

Write expected values by hand instead of repeating the formula, and make sure you have seen the test fail at least once. The planned test cases are listed in [MEL-tests-guide.md](MEL-tests-guide.md).

## Project structure

```text
mel/                    repository root
├── main.lua            runs the test suite
├── mel/                the library: copy this folder into your game
│   ├── init.lua
│   └── math/
│       └── vector.lua
└── tests/
    ├── runner.lua
    └── math/
        ├── vector_test.lua
        └── vector_tests/
            ├── arithmetic_operators/
            └── function/
```

## Roadmap

**Done**

- [x] Vector construction, arithmetic, length, distance, cloning and unpacking
- [x] Test runner

**Next: core math**

- [ ] Equality by value (`==`) and text output (`print(v)`)
- [ ] Normalization and dot product
- [ ] Angles and rotation
- [ ] Linear interpolation

**Later**

- **Foundation:** timers, events, input, resources, game states
- **Graphics:** camera, sprites, animation
- **Gameplay:** collisions, entities, scenes, tilemaps

Order and scope may change as the project grows.

## Contributing

Bug reports and suggestions are welcome in [Issues](https://github.com/imwiily/mel/issues). For code changes, please include tests and keep Mel free of external dependencies.

### Generative AI

Code in Mel is written by people. This includes the library, the tests, and any other file used in programming.

| Use of generative AI | Accepted |
| --- | --- |
| Writing code or tests for Mel | No |
| Research, studying and learning | Yes |
| Writing documents not used in programming, such as this README | Yes |

Please submit only code you wrote yourself and can explain.

This policy covers contributions to this repository. It does not add any condition to the license.

## License

Mel is released under the [MIT License](LICENSE).

---

Made by [imwiily](https://github.com/imwiily) with Lua and LÖVE.
