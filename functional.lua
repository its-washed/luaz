local functional = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] functional." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

function functional.compose(...)
  local fns = {...}
  if #fns == 0 then
    handle_error("compose", "No functions provided", "Pass at least one function, e.g. functional.compose(fn1, fn2)")
    return functional.identity
  end
  for i, fn in ipairs(fns) do
    if type(fn) ~= "function" then
      handle_error("compose", "Argument " .. i .. " is not a function, got " .. type(fn), "All arguments must be functions")
      return functional.identity
    end
  end
  return function(...)
    local args = {...}
    local result = fns[#fns](table.unpack(args))
    for i = #fns - 1, 1, -1 do
      result = fns[i](result)
    end
    return result
  end
end

function functional.pipe(value, ...)
  local fns = {...}
  for i, fn in ipairs(fns) do
    if type(fn) ~= "function" then
      handle_error("pipe", "Argument " .. (i + 1) .. " is not a function, got " .. type(fn), "All arguments after the value must be functions")
      return value
    end
  end
  local result = value
  for _, fn in ipairs(fns) do
    result = fn(result)
  end
  return result
end

function functional.curry(fn, ...)
  local args = {...}
  local n_args = #args
  if n_args >= 1 then
    return fn(table.unpack(args))
  end
  return function(...)
    local more = {...}
    local all = {}
    for _, v in ipairs(args) do table.insert(all, v) end
    for _, v in ipairs(more) do table.insert(all, v) end
    return functional.curry(fn, table.unpack(all))
  end
end

function functional.curry2(fn)
  if type(fn) ~= "function" then
    handle_error("curry2", "Expected a function, got " .. type(fn), "Pass a function, e.g. functional.curry2(function(a, b) return a + b end)")
    return functional.identity
  end
  return function(a)
    return function(b)
      return fn(a, b)
    end
  end
end

function functional.partial(fn, ...)
  local preset = {...}
  local preset_count = select("#", ...)
  return function(...)
    local args = {}
    for _, v in ipairs(preset) do table.insert(args, v) end
    for _, v in ipairs({...}) do table.insert(args, v) end
    return fn(table.unpack(args))
  end
end

function functional.once(fn)
  if type(fn) ~= "function" then
    handle_error("once", "Expected a function, got " .. type(fn), "Pass a function, e.g. functional.once(function() print('once') end)")
    return functional.noop
  end
  local called = false
  local result
  return function(...)
    if not called then
      called = true
      result = fn(...)
    end
    return result
  end
end

function functional.memoize(fn)
  if type(fn) ~= "function" then
    handle_error("memoize", "Expected a function, got " .. type(fn), "Pass a function, e.g. functional.memoize(function(x) return x*2 end)")
    return functional.identity
  end
  local cache = {}
  return function(...)
    local key = table.concat({...}, "|")
    if cache[key] ~= nil then
      return cache[key]
    end
    local result = fn(...)
    cache[key] = result
    return result
  end
end

function functional.throttle(fn, interval)
  if type(fn) ~= "function" then
    handle_error("throttle", "Expected 'fn' to be a function, got " .. type(fn), "Pass a function and an interval, e.g. functional.throttle(fn, 1.0)")
    return functional.noop
  end
  if type(interval) ~= "number" or interval < 0 then
    handle_error("throttle", "Expected 'interval' to be a non-negative number, got " .. tostring(interval), "Pass a number in seconds, e.g. functional.throttle(fn, 1.0)")
    return fn
  end
  local last = 0
  return function(...)
    local now = os.clock()
    if now - last >= interval then
      last = now
      return fn(...)
    end
  end
end

function functional.debounce(fn, delay)
  if type(fn) ~= "function" then
    handle_error("debounce", "Expected 'fn' to be a function, got " .. type(fn), "Pass a function and a delay, e.g. functional.debounce(fn, 0.5)")
    return functional.noop
  end
  if type(delay) ~= "number" or delay < 0 then
    handle_error("debounce", "Expected 'delay' to be a non-negative number, got " .. tostring(delay), "Pass a number in seconds, e.g. functional.debounce(fn, 0.5)")
    return fn
  end
  local timer = nil
  return function(...)
    local args = {...}
    if timer then
      timer = nil
    end
    timer = function()
      fn(table.unpack(args))
      timer = nil
    end
  end
end

function functional.negate(fn)
  return function(...)
    return not fn(...)
  end
end

function functional.identity(value)
  return value
end

function functional.constant(value)
  return function()
    return value
  end
end

function functional.noop()
end

function functional.tap(value, fn)
  if type(fn) ~= "function" then
    handle_error("tap", "Expected 'fn' to be a function, got " .. type(fn), "Pass a function, e.g. functional.tap(x, print)")
    return value
  end
  fn(value)
  return value
end

function functional.times(n, fn)
  if type(n) ~= "number" then
    handle_error("times", "Expected 'n' to be a number, got " .. type(n), "Pass a count and a function, e.g. functional.times(3, function(i) return i*2 end)")
    return {}
  end
  if type(fn) ~= "function" then
    handle_error("times", "Expected 'fn' to be a function, got " .. type(fn), "Pass a function, e.g. functional.times(3, function(i) return i*2 end)")
    return {}
  end
  local results = {}
  for i = 1, n do
    results[i] = fn(i)
  end
  return results
end

function functional.bind(fn, ...)
  local bound = {...}
  return function(...)
    local args = {}
    for _, v in ipairs(bound) do table.insert(args, v) end
    for _, v in ipairs({...}) do table.insert(args, v) end
    return fn(table.unpack(args))
  end
end

function functional.and_then(fn, after)
  return function(...)
    local result = fn(...)
    if result then
      return after(result)
    end
    return result
  end
end

function functional.either(fn_a, fn_b)
  return function(...)
    return fn_a(...) or fn_b(...)
  end
end

function functional.both(fn_a, fn_b)
  return function(...)
    return fn_a(...) and fn_b(...)
  end
end

function functional.complement(fn)
  return function(...)
    return not fn(...)
  end
end

return functional
