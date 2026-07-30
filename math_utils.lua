local math_utils = {}

function math_utils.clamp(value, min, max)
  return math.max(min, math.min(max, value))
end

function math_utils.lerp(a, b, t)
  return a + (b - a) * t
end

function math_utils.round(n)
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
  return math.random(min, max)
end

function math_utils.random_float(min, max)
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
  if n <= 1 then return 1 end
  return n * math_utils.factorial(n - 1)
end

function math_utils.percent(value, total)
  if total == 0 then return 0 end
  return (value / total) * 100
end

function math_utils.distance(x1, y1, x2, y2)
  return math.sqrt((x2 - x1)^2 + (y2 - y1)^2)
end

function math_utils.distance_3d(x1, y1, z1, x2, y2, z2)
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
  return math.sqrt(n)
end

function math_utils.pow(base, exp)
  return base ^ exp
end

function math_utils.log(n, base)
  base = base or math.e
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
  return math.pi * radius * radius
end

function math_utils.circumference(radius)
  return 2 * math.pi * radius
end

function math_utils.area_of_rectangle(width, height)
  return width * height
end

function math_utils.area_of_triangle(base, height)
  return 0.5 * base * height
end

function math_utils.volume_of_sphere(radius)
  return (4 / 3) * math.pi * radius ^ 3
end

function math_utils.volume_of_cylinder(radius, height)
  return math.pi * radius * radius * height
end

function math_utils.pythagoras(a, b)
  return math.sqrt(a * a + b * b)
end

return math_utils
