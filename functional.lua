local functional = {}

function functional.compose(...)
  local fns = {...}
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
  fn(value)
  return value
end

function functional.times(n, fn)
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
