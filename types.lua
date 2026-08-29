local types = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] types." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

types._type_map = {
  n = "nil",
  b = "boolean",
  num = "number",
  s = "string",
  t = "table",
  f = "function",
  th = "thread",
  ud = "userdata",
}

function types.type(value)
  return type(value)
end

function types.is(value, expected_type)
  if type(expected_type) ~= "string" then
    handle_error("is", "Expected 'expected_type' to be a string, got " .. type(expected_type), "Pass a type string, e.g. types.is(x, 'number')")
    return false
  end
  return type(value) == expected_type
end

function types.is_nil(value)
  return value == nil
end

function types.is_boolean(value)
  return type(value) == "boolean"
end

function types.is_number(value)
  return type(value) == "number"
end

function types.is_string(value)
  return type(value) == "string"
end

function types.is_table(value)
  return type(value) == "table"
end

function types.is_function(value)
  return type(value) == "function"
end

function types.is_thread(value)
  return type(value) == "thread"
end

function types.is_userdata(value)
  return type(value) == "userdata"
end

function types.is_integer(value)
  return type(value) == "number" and value == math.floor(value)
end

function types.is_float(value)
  return type(value) == "number" and value ~= math.floor(value)
end

function types.is_callable(value)
  if type(value) == "function" then return true end
  if type(value) == "table" and type(value.__call) == "function" then return true end
  return false
end

function types.is_empty(value)
  if value == nil then return true end
  if type(value) == "string" then return value == "" end
  if type(value) == "table" then
    local k = next(value)
    return k == nil
  end
  return false
end

function types.is_iterable(value)
  if type(value) ~= "table" then return false end
  return next(value) ~= nil
end

function types.is_indexable(value)
  return type(value) == "string" or type(value) == "table"
end

function types.to_boolean(value)
  return not not value
end

function types.to_number(value, default)
  if default ~= nil and type(default) ~= "number" then
    handle_error("to_number", "Expected 'default' to be a number or nil, got " .. type(default), "Pass a number or omit it, e.g. types.to_number('42')")
    return 0
  end
  local n = tonumber(value)
  if n then return n end
  return default or 0
end

function types.to_string(value)
  if value == nil then return "nil" end
  if type(value) == "string" then return value end
  if type(value) == "table" then
    local parts = {}
    for k, v in pairs(value) do
      table.insert(parts, tostring(k) .. "=" .. tostring(v))
    end
    return "{" .. table.concat(parts, ", ") .. "}"
  end
  return tostring(value)
end

function types.type_name(value)
  local t = type(value)
  if t == "number" then
    if value == math.floor(value) then
      return "integer"
    end
    return "float"
  end
  return t
end

function types.type_of(value)
  local t = type(value)
  if t == "table" then
    if getmetatable(value) then
      local mt = getmetatable(value)
      if mt.__name then
        return mt.__name
      end
    end
  end
  return t
end

function types.same_type(a, b)
  return type(a) == type(b)
end

function types.coerce_number(value, fallback)
  if fallback ~= nil and type(fallback) ~= "number" then
    handle_error("coerce_number", "Expected 'fallback' to be a number or nil, got " .. type(fallback), "Pass a number or omit it, e.g. types.coerce_number('42')")
    return 0
  end
  if type(value) == "number" then return value end
  if type(value) == "string" then
    local n = tonumber(value)
    if n then return n end
  end
  if type(value) == "boolean" then
    return value and 1 or 0
  end
  return fallback or 0
end

function types.coerce_string(value)
  if value == nil then return "nil" end
  return tostring(value)
end

function types.coerce_boolean(value)
  return not not value
end

function types.is_array(t)
  if type(t) ~= "table" then return false end
  local i = 0
  for _ in pairs(t) do
    i = i + 1
    if t[i] == nil then return false end
  end
  return true
end

function types.is_dict(t)
  if type(t) ~= "table" then return false end
  for k in pairs(t) do
    if type(k) ~= "string" then return false end
  end
  return true
end

function types.is_nan(value)
  return type(value) == "number" and value ~= value
end

function types.is_inf(value)
  return type(value) == "number" and (value == math.huge or value == -math.huge)
end

function types.is_finite(value)
  return type(value) == "number" and value == value and math.abs(value) ~= math.huge
end

function types.type_of_metatable(value)
  if type(value) ~= "table" then return nil end
  local mt = getmetatable(value)
  if mt and mt.__name then
    return mt.__name
  end
  return nil
end

function types.default(value, default)
  if value == nil then return default end
  return value
end

function types.truthy(value)
  return value ~= nil and value ~= false
end

function types.falsy(value)
  return value == nil or value == false
end

function types.class_name(value)
  local t = type(value)
  if t ~= "table" then return t end
  local mt = getmetatable(value)
  if mt then
    if mt.__name then return mt.__name end
    if mt.__index and type(mt.__index) == "table" and mt.__index.__name then
      return mt.__index.__name
    end
  end
  return "table"
end

function types.is_primitive(value)
  local t = type(value)
  return t ~= "table" and t ~= "function" and t ~= "thread" and t ~= "userdata"
end

function types.is_object(value)
  if type(value) ~= "table" then return false end
  return getmetatable(value) ~= nil
end

function types.is_likely_error(value)
  if type(value) ~= "table" then return false end
  if value.message or value.code or value.stack then return true end
  return false
end

return types
