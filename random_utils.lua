local random_utils = {}

function random_utils.seed()
  math.randomseed(os.time())
  math.random()
  math.random()
  math.random()
end

function random_utils.integer(min, max)
  return math.random(min, max)
end

function random_utils.float(min, max)
  return math.random() * (max - min) + min
end

function random_utils.boolean()
  return math.random() < 0.5
end

function random_utils.choice(t)
  if #t == 0 then return nil end
  return t[math.random(1, #t)]
end

function random_utils.choices(t, n)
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
  local shuffled = random_utils.shuffle(t)
  local result = {}
  for i = 1, math.min(n, #shuffled) do
    table.insert(result, shuffled[i])
  end
  return result
end

function random_utils.weighted_choice(items, weights)
  if #items ~= #weights then return nil end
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
  charset = charset or "abcdefghijklmnopqrstuvwxyz0123456789"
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
  return math.random(1, sides)
end

function random_utils.roll_dice(count, sides)
  local results = {}
  for i = 1, count do
    table.insert(results, math.random(1, sides))
  end
  return results
end

function random_utils.gaussian(mean, stddev)
  mean = mean or 0
  stddev = stddev or 1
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
  local area = random_utils.digits(3)
  local prefix = random_utils.digits(3)
  local line = random_utils.digits(4)
  return "+" .. country_code .. " (" .. area .. ") " .. prefix .. "-" .. line
end

return random_utils
