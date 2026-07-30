local table_utils = {}

function table_utils.map(t, fn)
  local result = {}
  for i, v in ipairs(t) do
    result[i] = fn(v, i)
  end
  return result
end

function table_utils.filter(t, fn)
  local result = {}
  for i, v in ipairs(t) do
    if fn(v, i) then
      table.insert(result, v)
    end
  end
  return result
end

function table_utils.reduce(t, fn, initial)
  local acc = initial
  for i, v in ipairs(t) do
    acc = fn(acc, v, i)
  end
  return acc
end

function table_utils.each(t, fn)
  for i, v in ipairs(t) do
    fn(v, i)
  end
end

function table_utils.contains(t, value)
  for _, v in ipairs(t) do
    if v == value then return true end
  end
  return false
end

function table_utils.keys(t)
  local keys = {}
  for k in pairs(t) do
    table.insert(keys, k)
  end
  return keys
end

function table_utils.values(t)
  local values = {}
  for _, v in pairs(t) do
    table.insert(values, v)
  end
  return values
end

function table_utils.merge(...)
  local result = {}
  for i = 1, select("#", ...) do
    local t = select(i, ...)
    for k, v in pairs(t) do
      result[k] = v
    end
  end
  return result
end

function table_utils.slice(t, start, finish)
  local result = {}
  for i = start, finish or #t do
    table.insert(result, t[i])
  end
  return result
end

function table_utils.sum(t)
  local total = 0
  for _, v in ipairs(t) do
    total = total + v
  end
  return total
end

function table_utils.first(t, default)
  return t[1] or default
end

function table_utils.last(t, default)
  return t[#t] or default
end

function table_utils.push(t, value)
  table.insert(t, value)
  return t
end

function table_utils.pop(t)
  return table.remove(t)
end

function table_utils.shift(t)
  return table.remove(t, 1)
end

function table_utils.unshift(t, value)
  table.insert(t, 1, value)
  return t
end

function table_utils.pairs(t)
  local i = 0
  return function()
    i = i + 1
    if t[i] ~= nil then
      return i, t[i]
    end
  end
end

function table_utils.ipairs(t)
  local i = 0
  return function()
    i = i + 1
    local v = t[i]
    if v ~= nil then
      return i, v
    end
  end
end

function table_utils.reverse(t)
  local result = {}
  for i = #t, 1, -1 do
    table.insert(result, t[i])
  end
  return result
end

function table_utils.unique(t)
  local seen = {}
  local result = {}
  for _, v in ipairs(t) do
    if not seen[v] then
      seen[v] = true
      table.insert(result, v)
    end
  end
  return result
end

function table_utils.concat(t, separator, i, j)
  return table.concat(t, separator, i, j)
end

function table_utils.sort(t, comp)
  table.sort(t, comp)
  return t
end

function table_utils.find(t, value)
  for i, v in ipairs(t) do
    if v == value then return i end
  end
  return nil
end

function table_utils.find_index(t, fn)
  for i, v in ipairs(t) do
    if fn(v, i) then return i end
  end
  return nil
end

function table_utils.some(t, fn)
  for i, v in ipairs(t) do
    if fn(v, i) then return true end
  end
  return false
end

function table_utils.every(t, fn)
  for i, v in ipairs(t) do
    if not fn(v, i) then return false end
  end
  return true
end

function table_utils.chunk(t, size)
  local result = {}
  for i = 1, #t, size do
    local chunk = {}
    for j = i, math.min(i + size - 1, #t) do
      table.insert(chunk, t[j])
    end
    table.insert(result, chunk)
  end
  return result
end

function table_utils.zip(...)
  local tables = {...}
  local result = {}
  local min_len = math.huge
  for _, t in ipairs(tables) do
    if #t < min_len then min_len = #t end
  end
  for i = 1, min_len do
    local row = {}
    for _, t in ipairs(tables) do
      table.insert(row, t[i])
    end
    table.insert(result, row)
  end
  return result
end

function table_utils.count(t)
  local n = 0
  for _ in pairs(t) do
    n = n + 1
  end
  return n
end

function table_utils.fill(n, value)
  local result = {}
  for i = 1, n do
    result[i] = value
  end
  return result
end

function table_utils.range(start, finish, step)
  local result = {}
  step = step or (start <= finish and 1 or -1)
  if step > 0 then
    for i = start, finish, step do table.insert(result, i) end
  else
    local i = start
    while i >= finish do
      table.insert(result, i)
      i = i + step
    end
  end
  return result
end

function table_utils.flatten(t)
  local result = {}
  local function _flatten(item)
    if type(item) == "table" then
      for _, v in ipairs(item) do
        _flatten(v)
      end
    else
      table.insert(result, item)
    end
  end
  _flatten(t)
  return result
end

function table_utils.group_by(t, fn)
  local result = {}
  for _, v in ipairs(t) do
    local key = fn(v)
    if not result[key] then result[key] = {} end
    table.insert(result[key], v)
  end
  return result
end

function table_utils.shuffle(t)
  local result = {}
  for _, v in ipairs(t) do table.insert(result, v) end
  for i = #result, 2, -1 do
    local j = math.random(1, i)
    result[i], result[j] = result[j], result[i]
  end
  return result
end

function table_utils.sample(t, n)
  local shuffled = table_utils.shuffle(t)
  local result = {}
  for i = 1, math.min(n or 1, #shuffled) do
    table.insert(result, shuffled[i])
  end
  return result
end

function table_utils.max_by(t, fn)
  local best, best_val = nil, -math.huge
  for _, v in ipairs(t) do
    local val = fn(v)
    if val > best_val then
      best, best_val = v, val
    end
  end
  return best
end

function table_utils.min_by(t, fn)
  local best, best_val = nil, math.huge
  for _, v in ipairs(t) do
    local val = fn(v)
    if val < best_val then
      best, best_val = v, val
    end
  end
  return best
end

function table_utils.pluck(t, key)
  local result = {}
  for _, v in ipairs(t) do
    table.insert(result, v[key])
  end
  return result
end

function table_utils.index_by(t, key)
  local result = {}
  for _, v in ipairs(t) do
    result[v[key]] = v
  end
  return result
end

function table_utils.difference(a, b)
  local b_set = {}
  for _, v in ipairs(b) do b_set[v] = true end
  local result = {}
  for _, v in ipairs(a) do
    if not b_set[v] then table.insert(result, v) end
  end
  return result
end

function table_utils.intersection(a, b)
  local b_set = {}
  for _, v in ipairs(b) do b_set[v] = true end
  local result = {}
  local seen = {}
  for _, v in ipairs(a) do
    if b_set[v] and not seen[v] then
      seen[v] = true
      table.insert(result, v)
    end
  end
  return result
end

function table_utils.union(...)
  local seen = {}
  local result = {}
  for i = 1, select("#", ...) do
    local t = select(i, ...)
    for _, v in ipairs(t) do
      if not seen[v] then
        seen[v] = true
        table.insert(result, v)
      end
    end
  end
  return result
end

function table_utils.compact(t)
  local result = {}
  for _, v in ipairs(t) do
    if v ~= nil then table.insert(result, v) end
  end
  return result
end

function table_utils.nth(t, n)
  return t[n]
end

function table_utils.take(t, n)
  local result = {}
  for i = 1, math.min(n, #t) do
    table.insert(result, t[i])
  end
  return result
end

function table_utils.skip(t, n)
  local result = {}
  for i = n + 1, #t do
    table.insert(result, t[i])
  end
  return result
end

function table_utils.frequencies(t)
  local freq = {}
  for _, v in ipairs(t) do
    freq[v] = (freq[v] or 0) + 1
  end
  return freq
end

function table_utils.to_pairs(t)
  local result = {}
  for k, v in pairs(t) do
    table.insert(result, {k, v})
  end
  return result
end

function table_utils.from_pairs(t)
  local result = {}
  for _, pair in ipairs(t) do
    result[pair[1]] = pair[2]
  end
  return result
end

return table_utils
