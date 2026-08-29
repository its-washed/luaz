local variables = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] variables." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

variables.basic_types = {
  nil_type = nil,
  boolean_type = true,
  number_type = 42,
  string_type = "hello",
  table_type = {},
  function_type = function() end,
}

function variables.type_of(value)
  return type(value)
end

function variables.is_nil(value)
  return value == nil
end

function variables.is_boolean(value)
  return type(value) == "boolean"
end

function variables.is_number(value)
  return type(value) == "number"
end

function variables.is_string(value)
  return type(value) == "string"
end

function variables.is_table(value)
  return type(value) == "table"
end

function variables.is_function(value)
  return type(value) == "function"
end

function variables.is_thread(value)
  return type(value) == "thread"
end

function variables.is_userdata(value)
  return type(value) == "userdata"
end

function variables.is_callable(value)
  if type(value) == "function" then return true end
  if type(value) == "table" and value.__call then return true end
  return false
end

function variables.is_iterable(value)
  if type(value) ~= "table" then return false end
  return next(value) ~= nil
end

function variables.to_boolean(value)
  return not not value
end

function variables.to_string(value)
  if value == nil then return "nil" end
  if type(value) == "string" then return value end
  if type(value) == "table" then
    return tostring(value)
  end
  return tostring(value)
end

function variables.to_number(value, base)
  if base ~= nil and type(base) ~= "number" then
    handle_error("to_number", "Expected 'base' to be a number or nil, got " .. type(base), "Pass a valid base (e.g. 10, 16) or omit it, e.g. variables.to_number('42')")
    return 0
  end
  local n = tonumber(value, base)
  return n or 0
end

function variables.type_name(value)
  local t = type(value)
  if t == "number" then
    if value == math.floor(value) then
      return "integer"
    else
      return "float"
    end
  end
  return t
end

function variables.is_integer(value)
  return type(value) == "number" and value == math.floor(value)
end

function variables.is_float(value)
  return type(value) == "number" and value ~= math.floor(value)
end

function variables.is_empty(value)
  if value == nil then return true end
  if type(value) == "string" then return value == "" end
  if type(value) == "table" then return next(value) == nil end
  return false
end

function variables.default(value, fallback)
  if value == nil then return fallback end
  return value
end

function variables.swap(a, b)
  return b, a
end

function variables.clone(value)
  if type(value) ~= "table" then return value end
  local copy = {}
  for k, v in pairs(value) do
    if type(v) == "table" then
      copy[k] = variables.clone(v)
    else
      copy[k] = v
    end
  end
  return copy
end

function variables.equal(a, b)
  if type(a) ~= type(b) then return false end
  if type(a) == "table" then
    if #a ~= #b then return false end
    for k, v in pairs(a) do
      if not variables.equal(v, b[k]) then return false end
    end
    return true
  end
  return a == b
end

function variables.scope_example()
  local outer = "I see the whole function"
  do
    local inner = "I only see this block"
    outer = outer .. " and inner blocks"
  end
  return outer
end

function variables.global_scope()
  return _G
end

function variables.environment()
  return _ENV or _G
end

function variables.type_safety(value)
  local t = type(value)
  if t == "nil" then return "nothing"
  elseif t == "boolean" then return "true or false"
  elseif t == "number" then return "a number"
  elseif t == "string" then return "text"
  elseif t == "table" then return "a collection"
  elseif t == "function" then return "callable"
  elseif t == "thread" then return "a coroutine"
  elseif t == "userdata" then return "C data"
  else return "unknown"
  end
end

function variables.multiple_assignment()
  local a, b, c = 1, 2, 3
  return a, b, c
end

function variables.swap_values(a, b)
  return b, a
end

function variables.type_coercion()
  return {
    string_concat = 10 .. " apples",
    arithmetic = "5" + 3,
    boolean_context = not not "hello",
    comparison = 0 == false,
  }
end

function variables.varargs(...)
  local args = {...}
  return args, select("#", ...)
end

function variables.global(name, value)
  if type(name) ~= "string" then
    handle_error("global", "Expected 'name' to be a string, got " .. type(name), "Pass a string name, e.g. variables.global('myVar', 42)")
    return nil
  end
  if value ~= nil then
    _G[name] = value
  end
  return _G[name]
end

function variables.pcall_safe(fn, ...)
  local ok, result = pcall(fn, ...)
  if ok then return result end
  return nil, result
end

function variables.gcinfo()
  return collectgarbage("count")
end

function variables.finalize()
  collectgarbage()
  collectgarbage()
end

return variables
