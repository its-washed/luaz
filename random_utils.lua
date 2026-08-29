local random_utils = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] random_utils." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

function random_utils.seed()
  math.randomseed(os.time())
  math.random()
  math.random()
  math.random()
end

function random_utils.integer(min, max)
  if type(min) ~= "number" or type(max) ~= "number" then
    handle_error("integer", "Expected 'min' and 'max' to be numbers, got " .. type(min) .. " and " .. type(max), "Pass two numbers, e.g. random_utils.integer(1, 10)")
    return nil
  end
  if min > max then
    handle_error("integer", "'min' (" .. min .. ") is greater than 'max' (" .. max .. ")", "Ensure min <= max, e.g. random_utils.integer(1, 10)")
    return nil
  end
  return math.random(min, max)
end

function random_utils.float(min, max)
  if type(min) ~= "number" or type(max) ~= "number" then
    handle_error("float", "Expected 'min' and 'max' to be numbers, got " .. type(min) .. " and " .. type(max), "Pass two numbers, e.g. random_utils.float(1.0, 10.0)")
    return nil
  end
  if min > max then
    handle_error("float", "'min' (" .. min .. ") is greater than 'max' (" .. max .. ")", "Ensure min <= max, e.g. random_utils.float(1.0, 10.0)")
    return nil
  end
  return math.random() * (max - min) + min
end

function random_utils.boolean()
  return math.random() < 0.5
end

function random_utils.choice(t)
  if type(t) ~= "table" then
    handle_error("choice", "Expected a table, got " .. type(t), "Pass a table of items, e.g. random_utils.choice({1, 2, 3})")
    return nil
  end
  if #t == 0 then
    handle_error("choice", "Table is empty", "Pass a non-empty table, e.g. random_utils.choice({1, 2, 3})")
    return nil
  end
  return t[math.random(1, #t)]
end

function random_utils.choices(t, n)
  if type(t) ~= "table" then
    handle_error("choices", "Expected 't' to be a table, got " .. type(t), "Pass a table, e.g. random_utils.choices({1, 2, 3}, 5)")
    return {}
  end
  if type(n) ~= "number" then
    handle_error("choices", "Expected 'n' to be a number, got " .. type(n), "Pass a count, e.g. random_utils.choices({1, 2, 3}, 5)")
    return {}
  end
  if #t == 0 then return {} end
  local result = {}
  for i = 1, n do
    table.insert(result, t[math.random(1, #t)])
  end
  return result
end

function random_utils.shuffle(t)
  local result = {}
  for _, v in ipairs(t) do
    table.insert(result, v)
  end
  for i = #result, 2, -1 do
    local j = math.random(1, i)
    result[i], result[j] = result[j], result[i]
  end
  return result
end

function random_utils.sample(t, n)
  if type(t) ~= "table" then
    handle_error("sample", "Expected 't' to be a table, got " .. type(t), "Pass a table, e.g. random_utils.sample({1, 2, 3}, 2)")
    return {}
  end
  if type(n) ~= "number" then
    handle_error("sample", "Expected 'n' to be a number, got " .. type(n), "Pass a count, e.g. random_utils.sample({1, 2, 3}, 2)")
    return {}
  end
  local shuffled = random_utils.shuffle(t)
  local result = {}
  for i = 1, math.min(n, #shuffled) do
    table.insert(result, shuffled[i])
  end
  return result
end

function random_utils.weighted_choice(items, weights)
  if type(items) ~= "table" or type(weights) ~= "table" then
    handle_error("weighted_choice", "Expected 'items' and 'weights' to be tables, got " .. type(items) .. " and " .. type(weights), "Pass two tables of equal length, e.g. random_utils.weighted_choice({'a', 'b'}, {70, 30})")
    return nil
  end
  if #items ~= #weights then
    handle_error("weighted_choice", "'items' (#" .. #items .. ") and 'weights' (#" .. #weights .. ") have different lengths", "Pass tables of equal length, e.g. random_utils.weighted_choice({'a', 'b'}, {70, 30})")
    return nil
  end
  if #items == 0 then
    handle_error("weighted_choice", "Both tables are empty", "Pass non-empty tables")
    return nil
  end
  local total = 0
  for _, w in ipairs(weights) do
    total = total + w
  end
  local r = math.random() * total
  local cumulative = 0
  for i, w in ipairs(weights) do
    cumulative = cumulative + w
    if r <= cumulative then
      return items[i]
    end
  end
  return items[#items]
end

function random_utils.string(length, charset)
  if type(length) ~= "number" then
    handle_error("string", "Expected 'length' to be a number, got " .. type(length), "Pass a number, e.g. random_utils.string(8)")
    return ""
  end
  if length < 0 then
    handle_error("string", "'length' must be non-negative, got " .. length, "Pass a non-negative number, e.g. random_utils.string(8)")
    return ""
  end
  charset = charset or "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  if #charset == 0 then
    handle_error("string", "Charset is empty", "Pass a non-empty charset or omit it for the default")
    return ""
  end
  local result = {}
  for i = 1, length do
    local index = math.random(1, #charset)
    table.insert(result, charset:sub(index, index))
  end
  return table.concat(result)
end

function random_utils.digits(length)
  return random_utils.string(length, "0123456789")
end

function random_utils.letters(length)
  return random_utils.string(length, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
end

function random_utils.hex_string(length)
  return random_utils.string(length, "0123456789abcdef")
end

function random_utils.uuid()
  local pattern = "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx"
  local result = {}
  for i = 1, #pattern do
    local c = pattern:sub(i, i)
    if c == "x" then
      table.insert(result, string.format("%x", math.random(0, 15)))
    elseif c == "y" then
      table.insert(result, string.format("%x", math.random(8, 11)))
    else
      table.insert(result, c)
    end
  end
  return table.concat(result)
end

function random_utils.color()
  local r = math.random(0, 255)
  local g = math.random(0, 255)
  local b = math.random(0, 255)
  return string.format("#%02x%02x%02x", r, g, b)
end

function random_utils.coin_flip()
  return math.random() < 0.5 and "heads" or "tails"
end

function random_utils.dice(sides)
  sides = sides or 6
  if type(sides) ~= "number" then
    handle_error("dice", "Expected 'sides' to be a number, got " .. type(sides), "Pass a number, e.g. random_utils.dice(6)")
    return nil
  end
  if sides < 1 then
    handle_error("dice", "'sides' must be at least 1, got " .. sides, "Pass a positive number, e.g. random_utils.dice(6)")
    return nil
  end
  return math.random(1, sides)
end

function random_utils.roll_dice(count, sides)
  if type(count) ~= "number" then
    handle_error("roll_dice", "Expected 'count' to be a number, got " .. type(count), "Pass a number, e.g. random_utils.roll_dice(3, 6)")
    return {}
  end
  if type(sides) ~= "number" or sides < 1 then
    handle_error("roll_dice", "Expected 'sides' to be a positive number, got " .. tostring(sides), "Pass a positive number, e.g. random_utils.roll_dice(3, 6)")
    return {}
  end
  local results = {}
  for i = 1, count do
    table.insert(results, math.random(1, sides))
  end
  return results
end

function random_utils.gaussian(mean, stddev)
  mean = mean or 0
  stddev = stddev or 1
  if type(mean) ~= "number" or type(stddev) ~= "number" then
    handle_error("gaussian", "Expected 'mean' and 'stddev' to be numbers", "Pass numbers, e.g. random_utils.gaussian(0, 1)")
    return nil
  end
  if stddev < 0 then
    handle_error("gaussian", "'stddev' must be non-negative, got " .. stddev, "Pass a non-negative number, e.g. random_utils.gaussian(0, 1)")
    return nil
  end
  local u1 = math.random()
  local u2 = math.random()
  local z0 = math.sqrt(-2 * math.log(u1)) * math.cos(2 * math.pi * u2)
  return z0 * stddev + mean
end

function random_utils.pick_index(t)
  if #t == 0 then return nil end
  return math.random(1, #t)
end

function random_utils.phone(country_code)
  country_code = country_code or "1"
  if type(country_code) ~= "string" then
    handle_error("phone", "Expected 'country_code' to be a string, got " .. type(country_code), "Pass a string, e.g. random_utils.phone('1')")
    return nil
  end
  local area = random_utils.digits(3)
  local prefix = random_utils.digits(3)
  local line = random_utils.digits(4)
  return "+" .. country_code .. " (" .. area .. ") " .. prefix .. "-" .. line
end

return random_utils
