local validation_utils = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] validation_utils." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

function validation_utils.is_email(s)
  if type(s) ~= "string" then
    handle_error("is_email", "Expected a string, got " .. type(s), "Pass a string, e.g. validation_utils.is_email('user@example.com')")
    return false
  end
  return s:match("^[%w%.%%%+%-_]+@[%w%-]+%.%w%w+$") ~= nil
end

function validation_utils.is_url(s)
  if type(s) ~= "string" then
    handle_error("is_url", "Expected a string, got " .. type(s), "Pass a string, e.g. validation_utils.is_url('https://example.com')")
    return false
  end
  return s:match("^https?://[%w%-%.]+:%d+/?") ~= nil
      or s:match("^https?://[%w%-%.]+/?") ~= nil
end

function validation_utils.is_ipv4(s)
  if type(s) ~= "string" then
    handle_error("is_ipv4", "Expected a string, got " .. type(s), "Pass a string, e.g. validation_utils.is_ipv4('192.168.1.1')")
    return false
  end
  local octets = {}
  for octet in s:gmatch("%d+") do
    table.insert(octets, tonumber(octet))
  end
  if #octets ~= 4 then return false end
  for _, o in ipairs(octets) do
    if o < 0 or o > 255 then return false end
  end
  return true
end

function validation_utils.is_phone(s)
  if type(s) ~= "string" then
    handle_error("is_phone", "Expected a string, got " .. type(s), "Pass a string, e.g. validation_utils.is_phone('123-456-7890')")
    return false
  end
  local cleaned = s:gsub("%D", "")
  return #cleaned >= 7 and #cleaned <= 15
end

function validation_utils.is_zip_code(s, country)
  if type(s) ~= "string" then
    handle_error("is_zip_code", "Expected 's' to be a string, got " .. type(s), "Pass a string, e.g. validation_utils.is_zip_code('12345')")
    return false
  end
  country = country or "US"
  if country == "US" then
    return s:match("^%d%d%d%d%d$") ~= nil
  end
  return false
end

function validation_utils.is_number(s)
  if type(s) ~= "string" and type(s) ~= "number" then
    handle_error("is_number", "Expected a string or number, got " .. type(s), "Pass a value, e.g. validation_utils.is_number('42')")
    return false
  end
  return tonumber(s) ~= nil
end

function validation_utils.is_integer(s)
  if type(s) ~= "string" and type(s) ~= "number" then
    handle_error("is_integer", "Expected a string or number, got " .. type(s), "Pass a value, e.g. validation_utils.is_integer('42')")
    return false
  end
  local n = tonumber(s)
  return n ~= nil and n == math.floor(n)
end

function validation_utils.is_positive(s)
  if type(s) ~= "string" and type(s) ~= "number" then
    handle_error("is_positive", "Expected a string or number, got " .. type(s), "Pass a value, e.g. validation_utils.is_positive('5')")
    return false
  end
  local n = tonumber(s)
  return n ~= nil and n > 0
end

function validation_utils.is_negative(s)
  if type(s) ~= "string" and type(s) ~= "number" then
    handle_error("is_negative", "Expected a string or number, got " .. type(s), "Pass a value, e.g. validation_utils.is_negative('-5')")
    return false
  end
  local n = tonumber(s)
  return n ~= nil and n < 0
end

function validation_utils.is_between(value, min, max)
  if type(value) == "number" then
    return value >= min and value <= max
  end
  if type(value) == "string" then
    return #value >= min and #value <= max
  end
  return false
end

function validation_utils.min_length(s, min)
  if type(s) ~= "string" then
    handle_error("min_length", "Expected 's' to be a string, got " .. type(s), "Pass a string and a number, e.g. validation_utils.min_length('hello', 3)")
    return false
  end
  if type(min) ~= "number" then
    handle_error("min_length", "Expected 'min' to be a number, got " .. type(min), "Pass a number, e.g. validation_utils.min_length('hello', 3)")
    return false
  end
  return #s >= min
end

function validation_utils.max_length(s, max)
  if type(s) ~= "string" then
    handle_error("max_length", "Expected 's' to be a string, got " .. type(s), "Pass a string and a number, e.g. validation_utils.max_length('hello', 10)")
    return false
  end
  if type(max) ~= "number" then
    handle_error("max_length", "Expected 'max' to be a number, got " .. type(max), "Pass a number, e.g. validation_utils.max_length('hello', 10)")
    return false
  end
  return #s <= max
end

function validation_utils.exact_length(s, len)
  if type(s) ~= "string" then
    handle_error("exact_length", "Expected 's' to be a string, got " .. type(s), "Pass a string and a number, e.g. validation_utils.exact_length('hello', 5)")
    return false
  end
  if type(len) ~= "number" then
    handle_error("exact_length", "Expected 'len' to be a number, got " .. type(len), "Pass a number, e.g. validation_utils.exact_length('hello', 5)")
    return false
  end
  return #s == len
end

function validation_utils.is_alphanumeric(s)
  return s:match("^[%w]+$") ~= nil
end

function validation_utils.is_alpha(s)
  return s:match("^[%a]+$") ~= nil
end

function validation_utils.is_digits(s)
  return s:match("^%d+$") ~= nil
end

function validation_utils.is_lowercase(s)
  return s == s:lower()
end

function validation_utils.is_uppercase(s)
  return s == s:upper()
end

function validation_utils.is_hex_color(s)
  return s:match("^#[%da-fA-F][%da-fA-F][%da-fA-F][%da-fA-F][%da-fA-F][%da-fA-F]$") ~= nil
end

function validation_utils.is_boolean_string(s)
  if type(s) ~= "string" then return false end
  local lowered = s:lower()
  return lowered == "true" or lowered == "false" or lowered == "yes" or lowered == "no"
end

function validation_utils.is_date(s)
  return s:match("^%d%d%d%d%-%d%d%-%d%d$") ~= nil
end

function validation_utils.is_time(s)
  return s:match("^%d%d:%d%d:%d%d$") ~= nil
end

function validation_utils.is_datetime(s)
  return s:match("^%d%d%d%d%-%d%d%-%d%d %d%d:%d%d:%d%d$") ~= nil
end

function validation_utils.is_credit_card(s)
  if type(s) ~= "string" then
    handle_error("is_credit_card", "Expected a string, got " .. type(s), "Pass a string, e.g. validation_utils.is_credit_card('4111111111111111')")
    return false
  end
  local cleaned = s:gsub("%D", "")
  if #cleaned < 13 or #cleaned > 19 then return false end
  local sum = 0
  local alternate = false
  for i = #cleaned, 1, -1 do
    local digit = tonumber(cleaned:sub(i, i))
    if alternate then
      digit = digit * 2
      if digit > 9 then
        digit = digit - 9
      end
    end
    sum = sum + digit
    alternate = not alternate
  end
  return sum % 10 == 0
end

function validation_utils.is_strong_password(s)
  if type(s) ~= "string" then
    handle_error("is_strong_password", "Expected a string, got " .. type(s), "Pass a string, e.g. validation_utils.is_strong_password('MyP@ssw0rd')")
    return false
  end
  if #s < 8 then return false end
  if not s:match("[A-Z]") then return false end
  if not s:match("[a-z]") then return false end
  if not s:match("[0-9]") then return false end
  if not s:match("[^%w]") then return false end
  return true
end

function validation_utils.is_username(s)
  return s:match("^[%w_%.%-]+$") ~= nil and #s >= 3 and #s <= 30
end

return validation_utils
