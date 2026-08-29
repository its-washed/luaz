local math_utils = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] math_utils." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

function math_utils.clamp(value, min, max)
  if type(value) ~= "number" or type(min) ~= "number" or type(max) ~= "number" then
    handle_error("clamp", "All arguments must be numbers, got " .. type(value) .. ", " .. type(min) .. ", " .. type(max), "Pass three numbers, e.g. math_utils.clamp(5, 0, 10)")
    return nil
  end
  return math.max(min, math.min(max, value))
end

function math_utils.lerp(a, b, t)
  if type(a) ~= "number" or type(b) ~= "number" or type(t) ~= "number" then
    handle_error("lerp", "All arguments must be numbers", "Pass three numbers, e.g. math_utils.lerp(0, 10, 0.5)")
    return nil
  end
  return a + (b - a) * t
end

function math_utils.round(n)
  if type(n) ~= "number" then
    handle_error("round", "Expected a number, got " .. type(n), "Pass a number, e.g. math_utils.round(3.7)")
    return nil
  end
  return math.floor(n + 0.5)
end

function math_utils.average(...)
  local sum = 0
  local count = select("#", ...)
  for i = 1, count do
    sum = sum + select(i, ...)
  end
  return sum / count
end

function math_utils.random_int(min, max)
  if type(min) ~= "number" or type(max) ~= "number" then
    handle_error("random_int", "Expected 'min' and 'max' to be numbers", "Pass two numbers, e.g. math_utils.random_int(1, 10)")
    return nil
  end
  if min > max then
    handle_error("random_int", "'min' (" .. min .. ") is greater than 'max' (" .. max .. ")", "Ensure min <= max")
    return nil
  end
  return math.random(min, max)
end

function math_utils.random_float(min, max)
  if type(min) ~= "number" or type(max) ~= "number" then
    handle_error("random_float", "Expected 'min' and 'max' to be numbers", "Pass two numbers, e.g. math_utils.random_float(1.0, 10.0)")
    return nil
  end
  if min > max then
    handle_error("random_float", "'min' (" .. min .. ") is greater than 'max' (" .. max .. ")", "Ensure min <= max")
    return nil
  end
  return math.random() * (max - min) + min
end

function math_utils.is_even(n)
  return n % 2 == 0
end

function math_utils.is_odd(n)
  return n % 2 ~= 0
end

function math_utils.sign(n)
  if n > 0 then return 1
  elseif n < 0 then return -1
  else return 0 end
end

function math_utils.map_range(value, in_min, in_max, out_min, out_max)
  return (value - in_min) * (out_max - out_min) / (in_max - in_min) + out_min
end

function math_utils.min(...)
  local args = {...}
  local m = args[1]
  for i = 2, #args do
    if args[i] < m then m = args[i] end
  end
  return m
end

function math_utils.max(...)
  local args = {...}
  local m = args[1]
  for i = 2, #args do
    if args[i] > m then m = args[i] end
  end
  return m
end

function math_utils.sum(...)
  local total = 0
  for i = 1, select("#", ...) do
    total = total + select(i, ...)
  end
  return total
end

function math_utils.product(...)
  local total = 1
  for i = 1, select("#", ...) do
    total = total * select(i, ...)
  end
  return total
end

function math_utils.factorial(n)
  if type(n) ~= "number" then
    handle_error("factorial", "Expected a number, got " .. type(n), "Pass a non-negative integer, e.g. math_utils.factorial(5)")
    return nil
  end
  if n < 0 then
    handle_error("factorial", "Cannot compute factorial of negative number " .. n, "Pass a non-negative integer, e.g. math_utils.factorial(5)")
    return nil
  end
  if n ~= math.floor(n) then
    handle_error("factorial", "Expected an integer, got " .. n, "Pass a whole number, e.g. math_utils.factorial(5)")
    return nil
  end
  if n <= 1 then return 1 end
  return n * math_utils.factorial(n - 1)
end

function math_utils.percent(value, total)
  if type(value) ~= "number" or type(total) ~= "number" then
    handle_error("percent", "Expected both arguments to be numbers", "Pass two numbers, e.g. math_utils.percent(3, 10)")
    return 0
  end
  if total == 0 then
    handle_error("percent", "Division by zero: 'total' is 0", "Pass a non-zero total")
    return 0
  end
  return (value / total) * 100
end

function math_utils.distance(x1, y1, x2, y2)
  if type(x1) ~= "number" or type(y1) ~= "number" or type(x2) ~= "number" or type(y2) ~= "number" then
    handle_error("distance", "All arguments must be numbers", "Pass four numbers, e.g. math_utils.distance(0, 0, 3, 4)")
    return nil
  end
  return math.sqrt((x2 - x1)^2 + (y2 - y1)^2)
end

function math_utils.distance_3d(x1, y1, z1, x2, y2, z2)
  if type(x1) ~= "number" or type(y1) ~= "number" or type(z1) ~= "number" or type(x2) ~= "number" or type(y2) ~= "number" or type(z2) ~= "number" then
    handle_error("distance_3d", "All arguments must be numbers", "Pass six numbers, e.g. math_utils.distance_3d(0, 0, 0, 1, 1, 1)")
    return nil
  end
  return math.sqrt((x2 - x1)^2 + (y2 - y1)^2 + (z2 - z1)^2)
end

function math_utils.radians(degrees)
  return degrees * math.pi / 180
end

function math_utils.degrees(radians)
  return radians * 180 / math.pi
end

function math_utils.median(...)
  local args = {...}
  table.sort(args)
  local n = #args
  if n % 2 == 1 then
    return args[(n + 1) / 2]
  else
    return (args[n / 2] + args[n / 2 + 1]) / 2
  end
end

function math_utils.mode(...)
  local counts = {}
  local max_count = 0
  local modes = {}
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    counts[v] = (counts[v] or 0) + 1
    if counts[v] > max_count then
      max_count = counts[v]
      modes = {v}
    elseif counts[v] == max_count then
      table.insert(modes, v)
    end
  end
  return modes, max_count
end

function math_utils.range(...)
  local args = {...}
  local min_val = args[1]
  local max_val = args[1]
  for i = 2, #args do
    if args[i] < min_val then min_val = args[i] end
    if args[i] > max_val then max_val = args[i] end
  end
  return max_val - min_val
end

function math_utils.standard_deviation(...)
  local args = {...}
  local n = #args
  local avg = math_utils.average(table.unpack(args))
  local sum_sq = 0
  for _, v in ipairs(args) do
    sum_sq = sum_sq + (v - avg)^2
  end
  return math.sqrt(sum_sq / n)
end

function math_utils.normalize(value, min, max)
  if type(value) ~= "number" or type(min) ~= "number" or type(max) ~= "number" then
    handle_error("normalize", "All arguments must be numbers", "Pass three numbers, e.g. math_utils.normalize(5, 0, 10)")
    return nil
  end
  if max == min then
    handle_error("normalize", "Division by zero: 'min' and 'max' are equal (" .. min .. ")", "Pass different min and max values")
    return 0
  end
  return (value - min) / (max - min)
end

function math_utils.lerp_angle(a, b, t)
  local diff = b - a
  while diff > math.pi do diff = diff - 2 * math.pi end
  while diff < -math.pi do diff = diff + 2 * math.pi end
  return a + diff * t
end

function math_utils.wrap(value, min, max)
  local range = max - min
  if range <= 0 then return min end
  return ((value - min) % range) + min
end

function math_utils.epsilon_equal(a, b, epsilon)
  epsilon = epsilon or 1e-10
  return math.abs(a - b) <= epsilon
end

function math_utils.ceil(n)
  return math.ceil(n)
end

function math_utils.floor(n)
  return math.floor(n)
end

function math_utils.abs(n)
  return math.abs(n)
end

function math_utils.sqrt(n)
  if type(n) ~= "number" then
    handle_error("sqrt", "Expected a number, got " .. type(n), "Pass a number, e.g. math_utils.sqrt(9)")
    return nil
  end
  if n < 0 then
    handle_error("sqrt", "Cannot compute square root of negative number " .. n, "Pass a non-negative number")
    return nil
  end
  return math.sqrt(n)
end

function math_utils.pow(base, exp)
  return base ^ exp
end

function math_utils.log(n, base)
  if type(n) ~= "number" then
    handle_error("log", "Expected 'n' to be a number, got " .. type(n), "Pass a number, e.g. math_utils.log(100, 10)")
    return nil
  end
  if n <= 0 then
    handle_error("log", "Cannot take logarithm of non-positive number " .. n, "Pass a positive number")
    return nil
  end
  base = base or math.e
  if type(base) ~= "number" or base <= 0 then
    handle_error("log", "'base' must be a positive number, got " .. tostring(base), "Pass a positive base, e.g. math_utils.log(100, 10)")
    return nil
  end
  if base == 1 then
    handle_error("log", "Base cannot be 1", "Use a base other than 1, e.g. math_utils.log(100, 10)")
    return nil
  end
  return math.log(n) / math.log(base)
end

function math_utils.sin(angle)
  return math.sin(angle)
end

function math_utils.cos(angle)
  return math.cos(angle)
end

function math_utils.tan(angle)
  return math.tan(angle)
end

function math_utils.atan(y, x)
  if x then return math.atan2(y, x) end
  return math.atan(y)
end

function math_utils.hypot(x, y)
  return math.sqrt(x * x + y * y)
end

function math_utils.gcd(a, b)
  a = math.abs(a)
  b = math.abs(b)
  while b ~= 0 do
    a, b = b, a % b
  end
  return a
end

function math_utils.lcm(a, b)
  if a == 0 or b == 0 then return 0 end
  return math.abs(a * b) / math_utils.gcd(a, b)
end

function math_utils.is_prime(n)
  if n <= 1 then return false end
  if n <= 3 then return true end
  if n % 2 == 0 or n % 3 == 0 then return false end
  local i = 5
  while i * i <= n do
    if n % i == 0 or n % (i + 2) == 0 then return false end
    i = i + 6
  end
  return true
end

function math_utils.fibonacci(n)
  if n <= 0 then return 0 end
  if n == 1 then return 1 end
  local a, b = 0, 1
  for i = 2, n do
    a, b = b, a + b
  end
  return b
end

function math_utils.vector_length(x, y, z)
  if z then
    return math.sqrt(x * x + y * y + z * z)
  end
  return math.sqrt(x * x + y * y)
end

function math_utils.dot_product(x1, y1, x2, y2)
  return x1 * x2 + y1 * y2
end

function math_utils.angle_between(x1, y1, x2, y2)
  local dot = math_utils.dot_product(x1, y1, x2, y2)
  local mag = math_utils.vector_length(x1, y1) * math_utils.vector_length(x2, y2)
  if mag == 0 then return 0 end
  return math.acos(math_utils.clamp(dot / mag, -1, 1))
end

function math_utils.linear(x, m, b)
  return m * x + b
end

function math_utils.quadratic(a, b, c)
  if type(a) ~= "number" or type(b) ~= "number" or type(c) ~= "number" then
    handle_error("quadratic", "All arguments must be numbers", "Pass three numbers, e.g. math_utils.quadratic(1, -5, 6)")
    return nil
  end
  if a == 0 then
    handle_error("quadratic", "Leading coefficient 'a' is 0, making it not a quadratic equation", "Pass a non-zero 'a' value")
    return nil
  end
  local discriminant = b * b - 4 * a * c
  if discriminant < 0 then return nil end
  local sqrt_d = math.sqrt(discriminant)
  local x1 = (-b + sqrt_d) / (2 * a)
  local x2 = (-b - sqrt_d) / (2 * a)
  return x1, x2
end

function math_utils.midpoint(x1, y1, x2, y2)
  return (x1 + x2) / 2, (y1 + y2) / 2
end

function math_utils.slope(x1, y1, x2, y2)
  if x2 == x1 then return nil end
  return (y2 - y1) / (x2 - x1)
end

function math_utils.area_of_circle(radius)
  if type(radius) ~= "number" then
    handle_error("area_of_circle", "Expected a number, got " .. type(radius), "Pass a number, e.g. math_utils.area_of_circle(5)")
    return nil
  end
  if radius < 0 then
    handle_error("area_of_circle", "Radius must be non-negative, got " .. radius, "Pass a non-negative number")
    return nil
  end
  return math.pi * radius * radius
end

function math_utils.circumference(radius)
  if type(radius) ~= "number" then
    handle_error("circumference", "Expected a number, got " .. type(radius), "Pass a number, e.g. math_utils.circumference(5)")
    return nil
  end
  if radius < 0 then
    handle_error("circumference", "Radius must be non-negative, got " .. radius, "Pass a non-negative number")
    return nil
  end
  return 2 * math.pi * radius
end

function math_utils.area_of_rectangle(width, height)
  if type(width) ~= "number" or type(height) ~= "number" then
    handle_error("area_of_rectangle", "Both arguments must be numbers", "Pass two numbers, e.g. math_utils.area_of_rectangle(4, 5)")
    return nil
  end
  if width < 0 or height < 0 then
    handle_error("area_of_rectangle", "Dimensions must be non-negative", "Pass non-negative numbers")
    return nil
  end
  return width * height
end

function math_utils.area_of_triangle(base, height)
  if type(base) ~= "number" or type(height) ~= "number" then
    handle_error("area_of_triangle", "Both arguments must be numbers", "Pass two numbers, e.g. math_utils.area_of_triangle(4, 5)")
    return nil
  end
  if base < 0 or height < 0 then
    handle_error("area_of_triangle", "Dimensions must be non-negative", "Pass non-negative numbers")
    return nil
  end
  return 0.5 * base * height
end

function math_utils.volume_of_sphere(radius)
  if type(radius) ~= "number" then
    handle_error("volume_of_sphere", "Expected a number, got " .. type(radius), "Pass a number, e.g. math_utils.volume_of_sphere(5)")
    return nil
  end
  if radius < 0 then
    handle_error("volume_of_sphere", "Radius must be non-negative, got " .. radius, "Pass a non-negative number")
    return nil
  end
  return (4 / 3) * math.pi * radius ^ 3
end

function math_utils.volume_of_cylinder(radius, height)
  if type(radius) ~= "number" or type(height) ~= "number" then
    handle_error("volume_of_cylinder", "Both arguments must be numbers", "Pass two numbers, e.g. math_utils.volume_of_cylinder(3, 10)")
    return nil
  end
  if radius < 0 or height < 0 then
    handle_error("volume_of_cylinder", "Dimensions must be non-negative", "Pass non-negative numbers")
    return nil
  end
  return math.pi * radius * radius * height
end

function math_utils.pythagoras(a, b)
  return math.sqrt(a * a + b * b)
end

return math_utils
