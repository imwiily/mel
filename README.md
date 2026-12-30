# Mel

A modular game development library written in Lua for [LÖVE](https://love2d.org/).

Mel provides reusable components and utilities designed to simplify game development while keeping developers in control of their code, architecture, and game loop.

The project focuses on simplicity, modularity, readability, and flexibility.

> **Development status:** Early development (`0.1.0-dev`). The public API is subject to change.

## Philosophy

Mel is built around a few fundamental principles:

- **Modularity** — Use only the components your project needs.
- **Simplicity** — Keep the API intuitive and predictable.
- **Flexibility** — Allow developers to organize their projects freely.
- **Transparency** — Keep internal behavior understandable and accessible.
- **Reliability** — Maintain automated tests for implemented features.
- **Independence** — Avoid unnecessary external dependencies.

Mel does not take ownership of the LÖVE callbacks or impose a specific game architecture.

## Features

### Mathematics

- Two-dimensional vectors
- Vector arithmetic
- Scalar multiplication and division
- Vector length and squared length
- Distance calculation
- Vector cloning
- Component unpacking
- Operator overloading

### Development

- Modular architecture
- Lua Language Server annotations
- Automated testing
- Custom test runner
- Error handling for supported operations

## Installation

Clone the repository:

```bash
git clone https://github.com/imwiily/mel.git
```

Copy the `mel` directory into your LÖVE project.

```text
your-game/
├── mel/
│   ├── init.lua
│   └── math/
│       └── vector.lua
└── main.lua
```

Import the library:

```lua
local mel = require("mel")
```

You can also import individual modules directly:

```lua
local Vector = require("mel.math.vector")
```

## Quick Start

The following example demonstrates how to use Mel vectors to move an object across the screen.

```lua
local mel = require("mel")
local Vector = mel.Vector

local position = Vector.new(100, 100)
local velocity = Vector.new(150, 0)

function love.update(dt)
    position = position + velocity * dt
end

function love.draw()
    love.graphics.circle("fill", position.x, position.y, 20)
end
```

## API Reference

### Vector

The `Vector` module represents a two-dimensional mathematical vector with `x` and `y` components.

```lua
local Vector = require("mel.math.vector")
```

### Constructor

#### `Vector.new(x, y)`

Creates a new vector.

| Parameter | Type | Default | Description |
|-----------|--------|---------|-------------|
| `x` | number | `0` | Horizontal component |
| `y` | number | `0` | Vertical component |

**Returns:** `Vector`

```lua
local a = Vector.new(10, 20)
local b = Vector.new(5)
local c = Vector.new()
```

### Properties

| Property | Type | Description |
|----------|--------|-------------|
| `x` | number | Horizontal component |
| `y` | number | Vertical component |

### Methods

| Method | Return type | Description |
|--------|-------------|-------------|
| `v:length()` | number | Returns the magnitude of the vector |
| `v:lengthSquared()` | number | Returns the squared magnitude |
| `v:distance(other)` | number | Returns the Euclidean distance between two vectors |
| `v:clone()` | Vector | Creates an independent copy of the vector |
| `v:unpack()` | number, number | Returns both components individually |

#### `Vector:length()`

Calculates the magnitude of the vector.

```lua
local v = Vector.new(3, 4)

print(v:length()) -- 5
```

#### `Vector:lengthSquared()`

Calculates the squared magnitude without performing a square root.

Useful for comparing distances and magnitudes.

```lua
local v = Vector.new(3, 4)

print(v:lengthSquared()) -- 25
```

#### `Vector:distance(other)`

Calculates the Euclidean distance between two vectors.

```lua
local a = Vector.new(0, 0)
local b = Vector.new(3, 4)

print(a:distance(b)) -- 5
```

#### `Vector:clone()`

Creates an independent copy of a vector.

```lua
local original = Vector.new(10, 20)
local copy = original:clone()

copy.x = 50

print(original.x) -- 10
print(copy.x)     -- 50
```

#### `Vector:unpack()`

Returns the individual components of a vector.

```lua
local v = Vector.new(10, 20)

local x, y = v:unpack()

print(x, y) -- 10 20
```

### Arithmetic Operators

Mel supports arithmetic operations through Lua metamethods.

All supported arithmetic operations return a new vector and preserve the original operands.

| Operator | Operation | Example |
|----------|-----------|---------|
| `+` | Vector addition | `a + b` |
| `-` | Vector subtraction | `a - b` |
| `-` | Vector negation | `-a` |
| `*` | Scalar multiplication | `a * 2` |
| `*` | Reverse scalar multiplication | `2 * a` |
| `/` | Scalar division | `a / 2` |
| `/` | Component-wise division of a scalar by a vector | `2 / a` |

```lua
local a = Vector.new(10, 20)
local b = Vector.new(5, 10)

local addition       = a + b  -- (15, 30)
local subtraction    = a - b  -- (5, 10)
local negation       = -a     -- (-10, -20)
local multiplication = a * 2  -- (20, 40)
local division       = a / 2  -- (5, 10)
local reverse        = 2 / a  -- (0.2, 0.1)
```

### Error Handling

Mel raises errors when supported multiplication and division operations receive invalid operands.

Division by zero is prohibited.

```lua
local v = Vector.new(10, 20)

local result = v / 0 -- Error
```

Reverse division also requires both vector components to be nonzero.

```lua
local v = Vector.new(0, 20)

local result = 2 / v -- Error
```

## Project Structure

```text
mel/
├── mel/
│   ├── init.lua
│   └── math/
│       └── vector.lua
├── tests/
│   ├── runner.lua
│   └── math/
│       ├── vector_test.lua
│       └── vector_tests/
│           ├── function/
│           └── arithmetic_operators/
└── main.lua
```

| Directory | Responsibility |
|-----------|----------------|
| `mel/` | Library source code |
| `mel/math/` | Mathematical modules and utilities |
| `tests/` | Automated testing infrastructure |
| `tests/math/` | Mathematical module tests |

## Testing

Mel includes a custom test runner built with Lua.

The testing system uses `assert` and `pcall` to execute individual tests, capture failures, and generate execution summaries.

### Running Tests

From the repository root, execute:

```bash
love .
```

On macOS, if LÖVE is installed in the Applications directory:

```bash
/Applications/love.app/Contents/MacOS/love .
```

### Test Coverage

The current test suite includes:

- Vector construction
- Default values
- Vector length
- Squared length
- Distance calculation
- Cloning and reference independence
- Component unpacking
- Addition
- Subtraction
- Negation
- Multiplication
- Division
- Invalid arithmetic operands
- Division by zero

New features should include corresponding tests whenever applicable.

## Roadmap

The following roadmap represents the intended direction of the project. Features and priorities may change during development.

### Phase 1 — Core Mathematics

- [x] Vector construction
- [x] Vector arithmetic
- [x] Length and squared length
- [x] Distance calculation
- [x] Vector cloning
- [x] Component unpacking
- [x] Automated testing infrastructure
- [ ] Vector equality
- [ ] String representation
- [ ] Vector normalization
- [ ] Dot product
- [ ] Angle calculation
- [ ] Vector rotation
- [ ] Linear interpolation
- [ ] Transformations
- [ ] Additional mathematical utilities

### Phase 2 — Foundation

- [ ] Color utilities
- [ ] Timers
- [ ] Event system
- [ ] Input management
- [ ] Resource management
- [ ] State management

### Phase 3 — Graphics

- [ ] Camera system
- [ ] Sprite management
- [ ] Animation system
- [ ] Sprite sheets
- [ ] Rendering utilities

### Phase 4 — Game Development

- [ ] Collision detection
- [ ] Entity management
- [ ] Scene management
- [ ] Tilemap support
- [ ] User interface components

### Phase 5 — Stability

- [ ] Performance benchmarking
- [ ] Memory optimization
- [ ] Extended test coverage
- [ ] Complete API documentation
- [ ] Example projects
- [ ] Stable public API

## Contributing

Mel is currently in early development.

Bug reports, feature suggestions, and discussions are welcome through [GitHub Issues](https://github.com/imwiily/mel/issues).

Contributions should prioritize:

- Clear and readable Lua code
- Consistent naming conventions
- Minimal external dependencies
- Appropriate type annotations
- Automated tests
- Backward compatibility whenever possible

## Author

Developed by [imwiily](https://github.com/imwiily).

---

Made with Lua and LÖVE.
