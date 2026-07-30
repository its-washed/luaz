# luaz — A simple Lua library for beginners

luaz is a beginner-friendly Lua library with helper functions for **tables, strings, math, types, variables, I/O, time, colors, random, functional programming, and validation**. It's designed to make learning Lua easier — over **250 functions** across **11 modules**.

---

## Getting started

### What is Lua?

Lua is a simple, fast programming language. You write code in `.lua` files and run them.

### Installation

**Option 1 — Copy the folder** (easiest)

Copy the `luaz` folder into your project folder. Your project should look like:

```
my_project/
  main.lua        <-- your code
  luaz/           <-- the library folder
    init.lua
    table_utils.lua
    string_utils.lua
    math_utils.lua
    types.lua
    variables.lua
    io_utils.lua
    time_utils.lua
    color_utils.lua
    random_utils.lua
    functional.lua
    validation_utils.lua
    examples.lua
```

**Option 2 — One file** (for simple scripts)

If you only want one module, copy just that file. For example, copy just `luaz/table_utils.lua` and use:

```lua
local table_utils = require("table_utils")
print(table_utils.map({1,2,3}, function(n) return n*2 end))
```

### Your first script

Create `hello.lua`:

```lua
local luaz = require("luaz")

print(luaz.string.upper("hello world"))
print(luaz.math.round(3.7))
```

Run it:

```bash
lua hello.lua
```

Output:
```
HELLO WORLD
4
```

---

## Lua basics (for beginners)

### Comments

```lua
-- this is a comment
--[[ this is a
     multi-line comment ]]
```

### Variables

```lua
local name = "Alice"     -- string
local age = 25           -- number
local is_cool = true     -- boolean
local nothing = nil      -- nil (no value)
local items = {1, 2, 3}  -- table (list)
```

Use `local` to create a variable. Without `local`, the variable is global.

### If/else

```lua
local score = 85

if score >= 90 then
  print("A")
elseif score >= 80 then
  print("B")
else
  print("C")
end
```

### Loops

```lua
-- for loop (counting)
for i = 1, 5 do
  print(i)
end

-- looping over a list
local fruits = {"apple", "banana", "cherry"}
for i, fruit in ipairs(fruits) do
  print(i, fruit)
end

-- looping over a table with named keys
local person = {name = "Bob", age = 30}
for key, value in pairs(person) do
  print(key, value)
end

-- while loop
local x = 0
while x < 3 do
  x = x + 1
end
```

### Functions

```lua
local function greet(name)
  return "Hello, " .. name .. "!"
end

print(greet("Lua"))  -- "Hello, Lua!"
```

### Printing and debugging

```lua
print("hello")            -- print to console
print("value:", 42)       -- print multiple things
print(type("hello"))      -- "string"
print(tostring({}))       -- table: 0x...

-- debug helpers from luaz
local luaz = require("luaz")
print(luaz.types.to_string({a = 1, b = {c = 2}}))
```

---

## Full module reference

### `luaz.table` — Table helpers

Tables are Lua's main way to store lists and data.

```lua
local t = {1, 2, 3, 4, 5}
```

| Function | What it does | Example |
|---|---|---|
| `map(t, fn)` | Make a new list by changing each item | `luaz.table.map({1,2,3}, function(n) return n*2 end)` → `{2,4,6}` |
| `filter(t, fn)` | Keep only items that pass a test | `luaz.table.filter({1,2,3,4}, function(n) return n%2==0 end)` → `{2,4}` |
| `reduce(t, fn, start)` | Combine all items into one value | `luaz.table.reduce({1,2,3}, function(a,n) return a+n end, 0)` → `6` |
| `each(t, fn)` | Do something with each item | `luaz.table.each({1,2,3}, print)` |
| `contains(t, value)` | Check if a value exists | `luaz.table.contains({1,2,3}, 2)` → `true` |
| `keys(t)` | Get all keys from a table | `luaz.table.keys({a=1, b=2})` → `{"a","b"}` |
| `values(t)` | Get all values from a table | `luaz.table.values({a=1, b=2})` → `{1,2}` |
| `merge(...)` | Combine multiple tables | `luaz.table.merge({a=1}, {b=2})` → `{a=1, b=2}` |
| `slice(t, start, end)` | Get part of a list | `luaz.table.slice({1,2,3,4,5}, 2, 4)` → `{2,3,4}` |
| `first(t)` | Get the first item | `luaz.table.first({1,2,3})` → `1` |
| `last(t)` | Get the last item | `luaz.table.last({1,2,3})` → `3` |
| `push(t, value)` | Add to the end | `luaz.table.push({1,2}, 3)` → `{1,2,3}` |
| `pop(t)` | Remove from the end | `luaz.table.pop({1,2,3})` → returns `3`, table becomes `{1,2}` |
| `shift(t)` | Remove from the front | `luaz.table.shift({1,2,3})` → returns `1`, table becomes `{2,3}` |
| `unshift(t, value)` | Add to the front | `luaz.table.unshift({1,2}, 0)` → `{0,1,2}` |
| `reverse(t)` | Reverse the order | `luaz.table.reverse({1,2,3})` → `{3,2,1}` |
| `unique(t)` | Remove duplicates | `luaz.table.unique({1,1,2,2,3})` → `{1,2,3}` |
| `concat(t, sep)` | Join into a string | `luaz.table.concat({1,2,3}, ",")` → `"1,2,3"` |
| `sort(t)` | Sort the list | `luaz.table.sort({3,1,2})` → `{1,2,3}` |
| `find(t, value)` | Find position of a value | `luaz.table.find({10,20,30}, 20)` → `2` |
| `some(t, fn)` | Check if any item passes a test | `luaz.table.some({1,2,3}, function(n) return n>2 end)` → `true` |
| `every(t, fn)` | Check if all items pass a test | `luaz.table.every({2,4,6}, function(n) return n%2==0 end)` → `true` |
| `chunk(t, size)` | Split into groups | `luaz.table.chunk({1,2,3,4,5,6}, 2)` → `{{1,2},{3,4},{5,6}}` |
| `zip(...)` | Combine lists side-by-side | `luaz.table.zip({1,2}, {"a","b"})` → `{{1,"a"},{2,"b"}}` |
| `count(t)` | Count all items (including named keys) | `luaz.table.count({a=1,b=2,c=3})` → `3` |
| `sum(t)` | Add up all numbers | `luaz.table.sum({1,2,3})` → `6` |
| `fill(n, value)` | Create a list of n values | `luaz.table.fill(5, 0)` → `{0,0,0,0,0}` |
| `range(start, finish, step)` | Generate a range of numbers | `luaz.table.range(1, 5)` → `{1,2,3,4,5}` |
| `flatten(t)` | Flatten nested lists | `luaz.table.flatten({1,{2,{3}}})` → `{1,2,3}` |
| `group_by(t, fn)` | Group items by a key | `luaz.table.group_by({1,2,3,4}, function(n) return n%2 end)` |
| `shuffle(t)` | Randomly shuffle a list | `luaz.table.shuffle({1,2,3,4,5})` |
| `sample(t, n)` | Pick n random items | `luaz.table.sample({1,2,3,4,5}, 2)` |
| `max_by(t, fn)` | Find item with max value | `luaz.table.max_by({{n=1},{n=3}}, function(x) return x.n end)` → `{n=3}` |
| `min_by(t, fn)` | Find item with min value | `luaz.table.min_by({{n=1},{n=3}}, function(x) return x.n end)` → `{n=1}` |
| `pluck(t, key)` | Get one key from each item | `luaz.table.pluck({{a=1},{a=2}}, "a")` → `{1,2}` |
| `index_by(t, key)` | Turn list into a dict by key | `luaz.table.index_by({{id="a",v=1}}, "id")` → `{a={id="a",v=1}}` |
| `difference(a, b)` | Items in a but not in b | `luaz.table.difference({1,2,3}, {2,3})` → `{1}` |
| `intersection(a, b)` | Items in both a and b | `luaz.table.intersection({1,2,3}, {2,3,4})` → `{2,3}` |
| `union(...)` | All items without duplicates | `luaz.table.union({1,2}, {2,3})` → `{1,2,3}` |
| `compact(t)` | Remove nil values | `luaz.table.compact({1,nil,2,nil,3})` → `{1,2,3}` |
| `frequencies(t)` | Count occurrences of each value | `luaz.table.frequencies({1,1,2,2,2})` → `{1=2, 2=3}` |
| `to_pairs(t)` | Convert dict to pairs | `luaz.table.to_pairs({a=1})` → `{{"a",1}}` |
| `from_pairs(t)` | Convert pairs back to dict | `luaz.table.from_pairs({{"a",1}})` → `{a=1}` |
| `nth(t, n)` | Get item at position n | `luaz.table.nth({10,20,30}, 2)` → `20` |
| `take(t, n)` | Get first n items | `luaz.table.take({1,2,3,4}, 2)` → `{1,2}` |
| `skip(t, n)` | Skip first n items | `luaz.table.skip({1,2,3,4}, 2)` → `{3,4}` |

---

### `luaz.string` — String helpers

Strings are text like `"hello"`.

```lua
local s = "  hello world  "
```

| Function | What it does | Example |
|---|---|---|
| `trim(s)` | Remove extra spaces at start/end | `luaz.string.trim("  hi  ")` → `"hi"` |
| `upper(s)` | Make uppercase | `luaz.string.upper("hello")` → `"HELLO"` |
| `lower(s)` | Make lowercase | `luaz.string.lower("HELLO")` → `"hello"` |
| `reverse(s)` | Reverse the text | `luaz.string.reverse("abc")` → `"cba"` |
| `split(s, delim)` | Split into a list | `luaz.string.split("a,b,c", ",")` → `{"a","b","c"}` |
| `starts_with(s, prefix)` | Check the beginning | `luaz.string.starts_with("hello", "he")` → `true` |
| `ends_with(s, suffix)` | Check the ending | `luaz.string.ends_with("hello", "lo")` → `true` |
| `replace(s, old, new)` | Replace text | `luaz.string.replace("hello world", "world", "lua")` → `"hello lua"` |
| `repeat_str(s, n)` | Repeat the text | `luaz.string.repeat_str("ab", 3)` → `"ababab"` |
| `count(s, pattern)` | Count how many times a pattern appears | `luaz.string.count("hello", "l")` → `2` |
| `is_empty(s)` | Check if empty or nil | `luaz.string.is_empty("")` → `true` |
| `pad_left(s, len, char)` | Add characters to the left | `luaz.string.pad_left("42", 5, "0")` → `"00042"` |
| `pad_right(s, len, char)` | Add characters to the right | `luaz.string.pad_right("42", 5, ".")` → `"42..."` |
| `center(s, len, char)` | Center with padding | `luaz.string.center("lua", 10, "-")` → `"---lua----"` |
| `lines(s)` | Split into lines | `luaz.string.lines("a\nb\nc")` → `{"a","b","c"}` |
| `first_char(s)` | Get first character | `luaz.string.first_char("hello")` → `"h"` |
| `last_char(s)` | Get last character | `luaz.string.last_char("hello")` → `"o"` |
| `char_at(s, i)` | Get character at position | `luaz.string.char_at("hello", 2)` → `"e"` |
| `slugify(s)` | Make URL-friendly | `luaz.string.slugify("Hello World!")` → `"hello-world"` |
| `truncate(s, len, suffix)` | Cut text with "..." | `luaz.string.truncate("long text", 6)` → `"long..."` |
| `words(s)` | Split by spaces | `luaz.string.words("hello world lua")` → `{"hello","world","lua"}` |
| `byte_length(s)` | Count bytes | `luaz.string.byte_length("hello")` → `5` |
| `char_length(s)` | Count characters (handles UTF-8) | `luaz.string.char_length("café")` → `4` |
| `interpolate(s, t)` | Fill in $name from a table | `luaz.string.interpolate("Hello $name", {name="Bob"})` → `"Hello Bob"` |
| `lines_count(s)` | Count how many lines | `luaz.string.lines_count("a\nb\nc")` → `3` |
| `capitalize(s)` | Capitalize first letter | `luaz.string.capitalize("hello")` → `"Hello"` |
| `title_case(s)` | Capitalize each word | `luaz.string.title_case("hello world")` → `"Hello World"` |
| `swap_case(s)` | Swap upper/lower case | `luaz.string.swap_case("Hello")` → `"hELLO"` |
| `camel_case(s)` | Convert to camelCase | `luaz.string.camel_case("hello world")` → `"helloWorld"` |
| `snake_case(s)` | Convert to snake_case | `luaz.string.snake_case("Hello World")` → `"hello_world"` |
| `kebab_case(s)` | Convert to kebab-case | `luaz.string.kebab_case("Hello World")` → `"hello-world"` |
| `pluralize(s)` | Make a word plural | `luaz.string.pluralize("cat")` → `"cats"` |
| `singularize(s)` | Make a word singular | `luaz.string.singularize("cats")` → `"cat"` |
| `ord(char)` | Get ASCII code of a char | `luaz.string.ord("A")` → `65` |
| `chr(code)` | Get char from ASCII code | `luaz.string.chr(65)` → `"A"` |
| `contains(s, sub)` | Check if string contains substring | `luaz.string.contains("hello", "ell")` → `true` |
| `index_of(s, sub)` | Find position of substring | `luaz.string.index_of("hello", "l")` → `3` |
| `last_index_of(s, sub)` | Find last position | `luaz.string.last_index_of("hello lol", "l")` → `8` |
| `remove(s, sub)` | Remove all occurrences | `luaz.string.remove("hello", "l")` → `"heo"` |
| `random(length)` | Generate random string | `luaz.string.random(8)` → `"a3k9xr2b"` |
| `mask(s, visible, char)` | Mask with stars | `luaz.string.mask("12345678", 4)` → `"****5678"` |
| `ellipsis(s, max_len)` | Truncate with ... | `luaz.string.ellipsis("long text", 6)` → `"lon..."` |

---

### `luaz.math` — Math helpers

```lua
local n = 42
```

| Function | What it does | Example |
|---|---|---|
| `clamp(value, min, max)` | Keep a number within range | `luaz.math.clamp(150, 0, 100)` → `100` |
| `lerp(a, b, t)` | Move from A to B by t (0 to 1) | `luaz.math.lerp(0, 100, 0.5)` → `50` |
| `round(n)` | Round to nearest integer | `luaz.math.round(3.7)` → `4` |
| `average(...)` | Average of numbers | `luaz.math.average(10, 20, 30)` → `20` |
| `random_int(min, max)` | Random whole number | `luaz.math.random_int(1, 10)` |
| `random_float(min, max)` | Random decimal | `luaz.math.random_float(0, 1)` |
| `is_even(n)` | Check if even | `luaz.math.is_even(4)` → `true` |
| `is_odd(n)` | Check if odd | `luaz.math.is_odd(3)` → `true` |
| `sign(n)` | Get sign (-1, 0, or 1) | `luaz.math.sign(-5)` → `-1` |
| `map_range(v, in_min, in_max, out_min, out_max)` | Move a number from one range to another | `luaz.math.map_range(0.5, 0, 1, 0, 100)` → `50` |
| `factorial(n)` | n! (e.g. 5! = 120) | `luaz.math.factorial(5)` → `120` |
| `distance(x1,y1, x2,y2)` | Distance between 2D points | `luaz.math.distance(0,0, 3,4)` → `5` |
| `distance_3d(x1,y1,z1, x2,y2,z2)` | Distance between 3D points | `luaz.math.distance_3d(0,0,0, 1,1,1)` |
| `radians(degrees)` | Convert degrees to radians | `luaz.math.radians(180)` → `3.14159...` |
| `degrees(radians)` | Convert radians to degrees | `luaz.math.degrees(math.pi)` → `180` |
| `median(...)` | Find the middle value | `luaz.math.median(1, 3, 2, 5, 4)` → `3` |
| `mode(...)` | Find most common value(s) | `luaz.math.mode(1,2,2,3,3,3)` → `{3}` |
| `standard_deviation(...)` | How spread out numbers are | `luaz.math.standard_deviation(1,2,3,4,5)` |
| `normalize(value, min, max)` | Convert to 0-1 range | `luaz.math.normalize(50, 0, 100)` → `0.5` |
| `percent(value, total)` | Calculate percentage | `luaz.math.percent(25, 200)` → `12.5` |
| `wrap(value, min, max)` | Wrap around (like degrees) | `luaz.math.wrap(370, 0, 360)` → `10` |
| `epsilon_equal(a, b)` | Compare floats safely | `luaz.math.epsilon_equal(0.1+0.2, 0.3)` → `true` |
| `lerp_angle(a, b, t)` | Lerp between angles properly | `luaz.math.lerp_angle(350, 10, 0.5)` |
| `sum(...)` | Add all numbers | `luaz.math.sum(1,2,3)` → `6` |
| `product(...)` | Multiply all numbers | `luaz.math.product(2,3,4)` → `24` |
| `min(...)` | Get the smallest | `luaz.math.min(3, 1, 4, 1, 5)` → `1` |
| `max(...)` | Get the largest | `luaz.math.max(3, 1, 4, 1, 5)` → `5` |
| `range(...)` | Difference between max and min | `luaz.math.range(3, 1, 9, 5)` → `8` |
| `ceil(n)` | Round up | `luaz.math.ceil(3.2)` → `4` |
| `floor(n)` | Round down | `luaz.math.floor(3.8)` → `3` |
| `abs(n)` | Absolute value | `luaz.math.abs(-5)` → `5` |
| `sqrt(n)` | Square root | `luaz.math.sqrt(9)` → `3` |
| `pow(base, exp)` | Raise to power | `luaz.math.pow(2, 3)` → `8` |
| `gcd(a, b)` | Greatest common divisor | `luaz.math.gcd(12, 18)` → `6` |
| `lcm(a, b)` | Least common multiple | `luaz.math.lcm(4, 6)` → `12` |
| `is_prime(n)` | Check if prime | `luaz.math.is_prime(17)` → `true` |
| `fibonacci(n)` | nth Fibonacci number | `luaz.math.fibonacci(10)` → `55` |
| `area_of_circle(r)` | Area of a circle | `luaz.math.area_of_circle(5)` → `78.54` |
| `circumference(r)` | Circumference | `luaz.math.circumference(5)` → `31.42` |
| `area_of_rectangle(w, h)` | Area of rectangle | `luaz.math.area_of_rectangle(4, 5)` → `20` |
| `area_of_triangle(b, h)` | Area of triangle | `luaz.math.area_of_triangle(4, 5)` → `10` |
| `volume_of_sphere(r)` | Volume of sphere | `luaz.math.volume_of_sphere(3)` |
| `volume_of_cylinder(r, h)` | Volume of cylinder | `luaz.math.volume_of_cylinder(3, 5)` |
| `pythagoras(a, b)` | Hypotenuse | `luaz.math.pythagoras(3, 4)` → `5` |
| `quadratic(a, b, c)` | Solve quadratic equation | `luaz.math.quadratic(1, -3, 2)` → `2, 1` |
| `midpoint(x1,y1, x2,y2)` | Midpoint between points | `luaz.math.midpoint(0,0, 4,4)` → `2, 2` |
| `slope(x1,y1, x2,y2)` | Slope of line | `luaz.math.slope(0,0, 2,4)` → `2` |
| `angle_between(x1,y1, x2,y2)` | Angle between vectors | `luaz.math.angle_between(1,0, 0,1)` |
| `vector_length(x, y, z)` | Length of vector | `luaz.math.vector_length(3, 4)` → `5` |

---

### `luaz.types` — Type checking

Check what kind of value something is.

```lua
luaz.types.is_number(42)       -- true
luaz.types.is_string("hello")  -- true
luaz.types.is_table({})        -- true
luaz.types.is_function(print)  -- true
luaz.types.is_boolean(true)    -- true
luaz.types.is_nil(nil)         -- true
luaz.types.is_callable(function() end)  -- true
luaz.types.is_empty({})        -- true
luaz.types.is_integer(3)       -- true
luaz.types.is_float(3.14)      -- true
luaz.types.is_indexable("hi")  -- true (strings and tables)
luaz.types.is_iterable({1,2})  -- true (has items)
```

Convert between types:

```lua
luaz.types.to_string(42)              -- "42"
luaz.types.to_string({a=1})          -- "{a=1}"
luaz.types.to_number("42")           -- 42
luaz.types.to_number("abc")          -- 0 (default)
luaz.types.to_number("abc", 999)     -- 999 (custom default)
luaz.types.to_boolean(nil)           -- false
luaz.types.coerce_number("123")      -- 123
luaz.types.coerce_number(true)       -- 1
luaz.types.coerce_string(nil)        -- "nil"
luaz.types.coerce_boolean(0)         -- false (only nil/false are false)
```

Other helpers:

```lua
luaz.types.type(42)                  -- "number"
luaz.types.type_name(3.14)           -- "float"
luaz.types.type_name(3)              -- "integer"
luaz.types.same_type(1, "a")         -- false
luaz.types.type_of({})               -- "table"
```

More advanced type checks:

```lua
luaz.types.is_array({1,2,3})        -- true (numbered list)
luaz.types.is_array({a=1})          -- false
luaz.types.is_dict({a=1})           -- true (string keys)
luaz.types.is_nan(0/0)              -- true (Not a Number)
luaz.types.is_inf(1/0)              -- true (infinity)
luaz.types.is_primitive(42)         -- true (not a table/function)
luaz.types.is_object(setmetatable({}, {}))  -- true (has metatable)
luaz.types.class_name(setmetatable({}, {__name="Player"}))  -- "Player"
luaz.types.truthy(0)                -- true (0 is truthy in Lua)
luaz.types.truthy(nil)              -- false
luaz.types.falsy(nil)               -- true
luaz.types.default(nil, 42)         -- 42
luaz.types.is_likely_error({message="err", code=500})  -- true
```

---

### `luaz.variables` — Variable types

Learn about and work with Lua's 8 basic types.

```lua
luaz.variables.type_of(nil)           -- "nil"
luaz.variables.type_of(true)          -- "boolean"
luaz.variables.type_of(42)            -- "number"
luaz.variables.type_of("hello")       -- "string"
luaz.variables.type_of({})            -- "table"
luaz.variables.type_of(function() end) -- "function"
luaz.variables.type_of(coroutine.create(function() end)) -- "thread"
luaz.variables.type_of(newproxy and newproxy(true))      -- "userdata" (if available)
```

More detailed type names:

```lua
luaz.variables.type_name(3.14)        -- "float" (more specific than type_of)
luaz.variables.type_name(42)          -- "integer"
luaz.variables.type_name("hello")     -- "string"
```

Check each type:

```lua
luaz.variables.is_nil(nil)                               -- true
luaz.variables.is_boolean(true)                          -- true
luaz.variables.is_number(42)                             -- true
luaz.variables.is_string("hello")                        -- true
luaz.variables.is_table({})                              -- true
luaz.variables.is_function(function() end)               -- true
luaz.variables.is_thread(coroutine.create(function() end)) -- true
luaz.variables.is_callable(function() end)               -- true
luaz.variables.is_iterable({1,2})                        -- true
```

Convert and manage values:

```lua
luaz.variables.to_string(nil)          -- "nil"
luaz.variables.to_number("42")         -- 42
luaz.variables.to_boolean("")          -- true (only nil/false are false)
luaz.variables.to_boolean(nil)         -- false
luaz.variables.default(nil, 5)         -- 5 (use fallback when nil)
luaz.variables.default(3, 5)           -- 3 (return value if not nil)
luaz.variables.is_empty({})            -- true
luaz.variables.is_empty("")            -- true
luaz.variables.is_empty(nil)           -- true
luaz.variables.clone({a = 1, b = {c = 2}})  -- deep copy (nested too)
luaz.variables.equal({1,2}, {1,2})     -- true (deep comparison)
luaz.variables.equal({a=1}, {a=2})     -- false
luaz.variables.swap(1, 2)              -- returns 2, 1
luaz.variables.scope_example()         -- demonstrates local vs block scope
luaz.variables.type_safety(42)         -- "a number"
luaz.variables.type_safety("hello")    -- "text"
luaz.variables.type_safety(nil)        -- "nothing"
luaz.variables.global("myvar", 10)     -- set a global variable
luaz.variables.gcinfo()                -- memory used in KB
luaz.variables.pcall_safe(function() error("oops") end)  -- nil, error msg
```

---

### `luaz.io` — File & I/O helpers

Read and write files, handle paths, get user input.

```lua
luaz.io.read_file("data.txt")         -- read entire file
luaz.io.write_file("out.txt", "hello") -- write to file
luaz.io.append_file("log.txt", "done") -- add to end of file
luaz.io.read_lines("data.txt")        -- read as list of lines
luaz.io.file_exists("myfile.lua")     -- true/false
luaz.io.file_size("myfile.lua")       -- bytes
luaz.io.copy_file("a.txt", "b.txt")   -- copy a file
luaz.io.delete_file("temp.txt")       -- delete
luaz.io.rename_file("old.lua", "new.lua")  -- rename

luaz.io.prompt("Enter name: ")        -- ask user for input
luaz.io.prompt_number("Enter age: ")  -- keep asking until number
luaz.io.prompt_yes_no("Continue?")    -- y/n input

luaz.io.extension("file.txt")         -- ".txt"
luaz.io.filename("/path/to/file.lua") -- "file.lua"
luaz.io.basename("file.txt")          -- "file"
luaz.io.dirname("/a/b/c.lua")        -- "/a/b"
luaz.io.join_paths("src", "lib", "utils.lua")  -- "src/lib/utils.lua"
luaz.io.tail("log.txt", 10)          -- last 10 lines
luaz.io.head("log.txt", 5)           -- first 5 lines
luaz.io.count_lines("data.txt")      -- number of lines
luaz.io.temp_file(".txt")            -- temporary file path
```

---

### `luaz.time` — Time & date helpers

```lua
luaz.time.now()                       -- current unix timestamp
luaz.time.today()                     -- "2024-01-15"
luaz.time.timestamp()                 -- "2024-01-15 14:30:00"
luaz.time.now_24h()                   -- "14:30:00"
luaz.time.format("%Y-%m-%d")          -- custom format
luaz.time.format_duration(3661)       -- "1h 1m 1s"
luaz.time.iso8601()                   -- "2024-01-15T14:30:00Z"
luaz.time.days_between(a, b)         -- days between two timestamps
luaz.time.hours_between(a, b)        -- hours between
luaz.time.minutes_between(a, b)      -- minutes between
luaz.time.seconds_between(a, b)      -- seconds between
luaz.time.is_leap_year(2024)         -- true
luaz.time.days_in_month(2, 2024)     -- 29
luaz.time.day_of_year()              -- 15
luaz.time.week_number()              -- 3
luaz.time.month_name()               -- "January"
luaz.time.day_name()                 -- "Monday"
luaz.time.is_weekend()               -- true/false
luaz.time.age(timestamp)             -- age in years from birth

-- stopwatch for timing code
local sw = luaz.time.stopwatch()
-- ... code to measure ...
print(sw.elapsed())                  -- seconds elapsed
sw.reset()
```

---

### `luaz.color` — Terminal colors

Add colors to your terminal output.

```lua
luaz.color.red("error text")
luaz.color.green("success text")
luaz.color.blue("info text")
luaz.color.yellow("warning text")
luaz.color.magenta("magenta text")
luaz.color.cyan("cyan text")
luaz.color.white("white text")
luaz.color.black("black text")

luaz.color.bold("bold text")
luaz.color.italic("italic text")
luaz.color.underline("underlined")
luaz.color.dim("dim text")
luaz.color.strikethrough("strikethrough")
luaz.color.blink("blink text")
luaz.color.reverse("reversed")
luaz.color.hidden("hidden text")

luaz.color.error("Error message")      -- red [ERROR]
luaz.color.warning("Warning")          -- yellow [WARN]
luaz.color.success("Done!")            -- green [OK]
luaz.color.info("Note")                -- blue [INFO]
luaz.color.rainbow("Hello!")           -- multi-color
luaz.color.progress_bar(7, 10)        -- [==========---] 70%
luaz.color.strip("\27[31mtext\27[0m") -- "text" (remove colors)
luaz.color.paint("text", "red", "white", {"bold"})
luaz.color.supports_color()           -- true/false
```

---

### `luaz.random` — Random generation

Roll dice, pick random items, generate strings.

```lua
luaz.random.seed()                     -- seed the random generator
luaz.random.integer(1, 100)           -- random whole number
luaz.random.float(0, 1)               -- random decimal
luaz.random.boolean()                  -- true or false
luaz.random.choice({"a","b","c"})     -- pick one random item
luaz.random.choices({"a","b","c"}, 2) -- pick multiple with repeats
luaz.random.shuffle({1,2,3,4,5})      -- shuffled list
luaz.random.sample({1,2,3,4,5}, 3)    -- pick unique items
luaz.random.weighted_choice({"a","b"}, {70, 30})  -- weighted pick
luaz.random.string(8)                 -- random 8-char string
luaz.random.digits(4)                 -- "4821"
luaz.random.letters(5)                -- "aBxZy"
luaz.random.hex_string(6)             -- "a3f9b1"
luaz.random.uuid()                    -- "550e8400-e29b-..."
luaz.random.color()                   -- "#ff00aa"
luaz.random.coin_flip()               -- "heads" or "tails"
luaz.random.dice(6)                   -- roll 1d6
luaz.random.roll_dice(3, 6)           -- roll 3d6, returns {2,5,1}
luaz.random.gaussian(0, 1)            -- normal distribution
luaz.random.phone("1")                -- "+1 (555) 123-4567"
```

---

### `luaz.fn` — Functional programming

Work with functions like building blocks.

```lua
-- combine functions
local add1_then_double = luaz.fn.compose(
  function(x) return x * 2 end,
  function(x) return x + 1 end
)
print(add1_then_double(5))            -- 12

-- pipe a value through functions
local result = luaz.fn.pipe(5,
  function(x) return x + 1 end,
  function(x) return x * 2 end
)                                      -- 12

-- call a function only once
local init = luaz.fn.once(function() return "done" end)
init()  -- "done"
init()  -- "done" (but function not called again)

-- memoize (cache results)
local fib = luaz.fn.memoize(function(n)
  if n <= 1 then return n end
  return fib(n-1) + fib(n-2)
end)

-- run something n times
luaz.fn.times(3, function(i) print(i) end)  -- 1 2 3

luaz.fn.identity(42)                  -- 42
luaz.fn.constant("hi")()              -- "hi"
luaz.fn.noop()                        -- does nothing (no operation)
luaz.fn.negate(is_even)(3)            -- true
luaz.fn.complement(is_even)(3)        -- true
luaz.fn.either(is_even, is_odd)(3)    -- true
luaz.fn.both(is_even, is_number)(4)   -- true
luaz.fn.tap(42, print)                -- prints 42, returns 42
luaz.fn.once(function() end)          -- only runs once
luaz.fn.partial(function(a,b) return a+b end, 5)(3)  -- 8
luaz.fn.bind(function(a,b) return a+b end, 5)(3)     -- 8
luaz.fn.curry2(function(a,b) return a+b end)(5)(3)   -- 8
```

---

### `luaz.validate` — Input validation

Check if data is valid — emails, URLs, passwords, etc.

```lua
luaz.validate.is_email("user@site.com")           -- true
luaz.validate.is_url("https://lua.org")           -- true
luaz.validate.is_ipv4("192.168.1.1")              -- true
luaz.validate.is_phone("+1-555-1234")             -- true
luaz.validate.is_zip_code("90210")                -- true
luaz.validate.is_number("42")                     -- true
luaz.validate.is_integer("42")                    -- true
luaz.validate.is_positive("5")                    -- true
luaz.validate.is_negative("-3")                   -- true
luaz.validate.is_between(5, 1, 10)               -- true
luaz.validate.is_between("hello", 2, 10)         -- true (length check)
luaz.validate.min_length("hello", 3)              -- true
luaz.validate.max_length("hello", 10)             -- true
luaz.validate.exact_length("cat", 3)              -- true
luaz.validate.is_alphanumeric("abc123")           -- true
luaz.validate.is_alpha("hello")                   -- true
luaz.validate.is_digits("12345")                  -- true
luaz.validate.is_lowercase("hello")               -- true
luaz.validate.is_uppercase("HELLO")               -- true
luaz.validate.is_hex_color("#ff00aa")             -- true
luaz.validate.is_date("2024-01-15")               -- true
luaz.validate.is_time("14:30:00")                 -- true
luaz.validate.is_datetime("2024-01-15 14:30:00")  -- true
luaz.validate.is_credit_card("4111111111111111")  -- true (Luhn check)
luaz.validate.is_strong_password("MyP@ss123")     -- true (8+ chars, upper, lower, digit, special)
luaz.validate.is_username("john_doe")             -- true (3-30 chars, word chars)
```

---

## Real-world examples

### Example 1: Grade calculator

```lua
local luaz = require("luaz")

local scores = {85, 92, 78, 95, 88}

local average = luaz.math.average(table.unpack(scores))
print("Average:", luaz.math.round(average))

local passed = luaz.table.filter(scores, function(s) return s >= 60 end)
print("Passed:", #passed, "out of", #scores)

local letter = luaz.math.clamp(average, 0, 100)
if letter >= 90 then
  print("Grade: A")
elseif letter >= 80 then
  print("Grade: B")
elseif letter >= 70 then
  print("Grade: C")
else
  print("Grade: F")
end
```

### Example 2: Shopping cart

```lua
local luaz = require("luaz")

local cart = {
  {item = "apple",  price = 1.5,  qty = 3},
  {item = "banana", price = 0.5,  qty = 6},
  {item = "cherry", price = 2.0,  qty = 2},
}

local total = luaz.table.reduce(cart, function(sum, product)
  return sum + product.price * product.qty
end, 0)

print("Total: $" .. luaz.math.round(total * 100) / 100)

local names = luaz.table.map(cart, function(p) return p.item end)
print("Items:", table.concat(names, ", "))
```

### Example 3: Text analysis

```lua
local luaz = require("luaz")

local text = "Lua is fun! Lua is fast. Lua is easy."

local word_list = luaz.string.words(luaz.string.lower(text))
local word_count = luaz.table.count(word_list)
local unique_words = luaz.table.unique(word_list)

print("Words:", word_count)
print("Unique words:", #unique_words)
print("Word list:", table.concat(unique_words, ", "))

local lua_count = luaz.string.count(luaz.string.lower(text), "lua")
print('"lua" appears', lua_count, "times")
```

### Example 4: Number guessing game

```lua
local luaz = require("luaz")

math.randomseed(os.time())
local secret = luaz.math.random_int(1, 100)
local guess = nil

while guess ~= secret do
  print("Guess a number (1-100):")
  guess = tonumber(io.read())
  if luaz.types.is_nil(guess) then
    print("Enter a number!")
  elseif guess < secret then
    print("Too low!")
  elseif guess > secret then
    print("Too high!")
  else
    print("Correct!")
  end
end
```

### Example 5: Temperature converter

```lua
local luaz = require("luaz")

local function celsius_to_fahrenheit(c)
  return luaz.math.map_range(c, 0, 100, 32, 212)
end

local function fahrenheit_to_celsius(f)
  return luaz.math.map_range(f, 32, 212, 0, 100)
end

print("0C in F:", luaz.math.round(celsius_to_fahrenheit(0)))
print("100C in F:", luaz.math.round(celsius_to_fahrenheit(100)))
print("32F in C:", luaz.math.round(fahrenheit_to_celsius(32)))
print("212F in C:", luaz.math.round(fahrenheit_to_celsius(212)))
```

### Example 7: Password generator

```lua
local luaz = require("luaz")

luaz.random.seed()

print("Password:", luaz.random.string(16))
print("PIN:", luaz.random.digits(6))
print("Hex key:", luaz.random.hex_string(8))
print("UUID:", luaz.random.uuid())
```

### Example 8: Colored log messages

```lua
local luaz = require("luaz")

luaz.io.write_file("log.txt", "")

local function log_info(msg)
  local time = luaz.time.timestamp()
  print(luaz.color.blue("[INFO] " .. time .. " - " .. msg))
  luaz.io.append_file("log.txt", "[INFO] " .. time .. " - " .. msg .. "\n")
end

local function log_error(msg)
  local time = luaz.time.timestamp()
  print(luaz.color.error(time .. " - " .. msg))
  luaz.io.append_file("log.txt", "[ERROR] " .. time .. " - " .. msg .. "\n")
end

log_info("Application started")
log_error("File not found")
```

### Example 9: Data validation

```lua
local luaz = require("luaz")

local user_input = {
  email = "not-an-email",
  password = "weak",
  age = "abc",
}

local errors = {}

if not luaz.validate.is_email(user_input.email) then
  table.insert(errors, "Invalid email")
end

if not luaz.validate.is_strong_password(user_input.password) then
  table.insert(errors, "Password too weak (need 8+ chars, upper, lower, digit, special)")
end

if not luaz.validate.is_positive(user_input.age) then
  table.insert(errors, "Age must be a positive number")
end

if #errors > 0 then
  for _, err in ipairs(errors) do
    print(luaz.color.red("- " .. err))
  end
else
  print(luaz.color.green("All inputs valid!"))
end
```

### Example 6: List statistics

```lua
local luaz = require("luaz")

local data = {12, 45, 23, 67, 34, 89, 15, 73, 42, 56}

print("Sum:", luaz.table.sum(data))
print("Count:", #data)
print("Average:", luaz.math.average(table.unpack(data)))
print("Min:", luaz.math.min(table.unpack(data)))
print("Max:", luaz.math.max(table.unpack(data)))
print("Median:", luaz.math.median(table.unpack(data)))
print("Range:", luaz.math.range(table.unpack(data)))
print("Std Dev:", luaz.math.standard_deviation(table.unpack(data)))

local sorted = luaz.table.sort(luaz.table.slice(data))
print("Sorted:", table.concat(sorted, ", "))
```

---

## Common tips for beginners

**Tip 1: Tables start at 1**

Lua lists start at index 1, not 0 like some other languages.

```lua
local t = {10, 20, 30}
print(t[1])  -- 10  (first item)
print(t[0])  -- nil (no item at 0)
```

**Tip 2: `..` joins strings**

```lua
local name = "Lua"
print("Hello, " .. name .. "!")  -- "Hello, Lua!"
```

**Tip 3: `nil` means nothing**

```lua
local x  -- x is nil
x = 5    -- x is 5
x = nil  -- x is gone
```

**Tip 4: Tables can be lists and dictionaries**

```lua
local list = {"a", "b", "c"}     -- numbered list
local dict = {name = "Lua", year = 1993}  -- named keys
local mixed = {1, 2, key = "value"}       -- both
```

**Tip 5: Use `local` always**

Always use `local` when creating variables. Global variables (without `local`) can cause bugs.

**Tip 6: Check for `nil` safely**

```lua
if not value then       -- true if nil or false
if value == nil then    -- true only if nil
```

**Tip 7: Seed random numbers**

```lua
math.randomseed(os.time())
```

Do this once at the start of your program.

**Tip 8: Debug with print**

```lua
print("value is:", value)
print("type is:", type(value))
print(luaz.types.to_string(value))
```

---

## Quick reference (all ~250 functions)

| Module | Functions |
|---|---|
| **luaz.table** | map, filter, reduce, each, contains, keys, values, merge, slice, first, last, push, pop, shift, unshift, reverse, unique, concat, sort, find, find_index, some, every, chunk, zip, count, sum, fill, range, flatten, group_by, shuffle, sample, max_by, min_by, pluck, index_by, difference, intersection, union, compact, nth, take, skip, frequencies, to_pairs, from_pairs |
| **luaz.string** | trim, upper, lower, reverse, split, starts_with, ends_with, replace, repeat_str, count, is_empty, pad_left, pad_right, center, lines, first_char, last_char, char_at, slugify, truncate, words, byte_length, char_length, interpolate, lines_count, capitalize, title_case, swap_case, camel_case, snake_case, kebab_case, pluralize, singularize, ord, chr, contains, index_of, last_index_of, remove, random, mask, ellipsis |
| **luaz.math** | clamp, lerp, round, average, random_int, random_float, is_even, is_odd, sign, map_range, factorial, distance, distance_3d, radians, degrees, median, mode, standard_deviation, normalize, percent, wrap, epsilon_equal, lerp_angle, sum, product, min, max, range, ceil, floor, abs, sqrt, pow, gcd, lcm, is_prime, fibonacci, sin, cos, tan, atan, hypot, area_of_circle, circumference, area_of_rectangle, area_of_triangle, volume_of_sphere, volume_of_cylinder, pythagoras, quadratic, midpoint, slope, angle_between, vector_length, dot_product, linear, log |
| **luaz.types** | type, is, is_nil, is_boolean, is_number, is_string, is_table, is_function, is_thread, is_userdata, is_integer, is_float, is_callable, is_empty, is_iterable, is_indexable, to_boolean, to_number, to_string, type_name, type_of, same_type, coerce_number, coerce_string, coerce_boolean, is_array, is_dict, is_nan, is_inf, is_finite, is_primitive, is_object, is_likely_error, class_name, type_of_metatable, truthy, falsy, default |
| **luaz.variables** | type_of, is_nil, is_boolean, is_number, is_string, is_table, is_function, is_thread, is_userdata, is_callable, is_iterable, to_boolean, to_string, to_number, type_name, is_integer, is_float, is_empty, default, swap, clone, equal, scope_example, type_safety, multiple_assignment, swap_values, type_coercion, varargs, global, pcall_safe, gcinfo, finalize |
| **luaz.io** | read_file, write_file, append_file, read_lines, file_exists, file_size, copy_file, delete_file, rename_file, read_stdin, read_stdin_number, prompt, prompt_number, prompt_yes_no, extension, filename, basename, dirname, join_paths, list_dir, temp_file, count_lines, tail, head |
| **luaz.time** | now, sleep, format, today, now_24h, timestamp, seconds_to, from_seconds, format_duration, iso8601, parse, days_between, hours_between, minutes_between, seconds_between, is_leap_year, days_in_month, stopwatch, age, day_of_year, week_number, month_name, day_name, is_weekend, countdown |
| **luaz.color** | colorize, red, green, yellow, blue, magenta, cyan, white, black, bold, italic, underline, dim, strikethrough, reverse, blink, hidden, error, warning, success, info, rainbow, progress_bar, strip, supports_color, paint |
| **luaz.random** | seed, integer, float, boolean, choice, choices, shuffle, sample, weighted_choice, string, digits, letters, hex_string, uuid, color, coin_flip, dice, roll_dice, gaussian, pick_index, phone |
| **luaz.fn** | compose, pipe, curry, curry2, partial, once, memoize, throttle, debounce, negate, identity, constant, noop, tap, times, bind, and_then, either, both, complement |
| **luaz.validate** | is_email, is_url, is_ipv4, is_phone, is_zip_code, is_number, is_integer, is_positive, is_negative, is_between, min_length, max_length, exact_length, is_alphanumeric, is_alpha, is_digits, is_lowercase, is_uppercase, is_hex_color, is_boolean_string, is_date, is_time, is_datetime, is_credit_card, is_strong_password, is_username |
