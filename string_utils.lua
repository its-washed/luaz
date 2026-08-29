local string_utils = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] string_utils." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

function string_utils.split(s, delimiter)
  if type(s) ~= "string" then
    handle_error("split", "Expected 's' to be a string, got " .. type(s), "Pass a string, e.g. string_utils.split('a,b,c', ',')")
    return {}
  end
  local result = {}
  local pattern = delimiter or "%s+"
  for match in s:gmatch("[^" .. pattern .. "]+") do
    table.insert(result, match)
  end
  return result
end

function string_utils.trim(s)
  if type(s) ~= "string" then
    handle_error("trim", "Expected a string, got " .. type(s), "Pass a string, e.g. string_utils.trim('  hello  ')")
    return ""
  end
  return s:match("^%s*(.-)%s*$")
end

function string_utils.upper(s)
  if type(s) ~= "string" then
    handle_error("upper", "Expected a string, got " .. type(s), "Pass a string, e.g. string_utils.upper('hello')")
    return ""
  end
  return s:upper()
end

function string_utils.lower(s)
  if type(s) ~= "string" then
    handle_error("lower", "Expected a string, got " .. type(s), "Pass a string, e.g. string_utils.lower('HELLO')")
    return ""
  end
  return s:lower()
end

function string_utils.reverse(s)
  if type(s) ~= "string" then
    handle_error("reverse", "Expected a string, got " .. type(s), "Pass a string, e.g. string_utils.reverse('hello')")
    return ""
  end
  return s:reverse()
end

function string_utils.starts_with(s, prefix)
  if type(s) ~= "string" then
    handle_error("starts_with", "Expected 's' to be a string, got " .. type(s), "Pass two strings, e.g. string_utils.starts_with('hello', 'he')")
    return false
  end
  if type(prefix) ~= "string" then
    handle_error("starts_with", "Expected 'prefix' to be a string, got " .. type(prefix), "Pass a string prefix, e.g. string_utils.starts_with('hello', 'he')")
    return false
  end
  return s:sub(1, #prefix) == prefix
end

function string_utils.ends_with(s, suffix)
  if type(s) ~= "string" then
    handle_error("ends_with", "Expected 's' to be a string, got " .. type(s), "Pass two strings, e.g. string_utils.ends_with('hello', 'lo')")
    return false
  end
  if type(suffix) ~= "string" then
    handle_error("ends_with", "Expected 'suffix' to be a string, got " .. type(suffix), "Pass a string suffix, e.g. string_utils.ends_with('hello', 'lo')")
    return false
  end
  return #s >= #suffix and s:sub(-#suffix) == suffix
end

function string_utils.repeat_str(s, n)
  return s:rep(n)
end

function string_utils.replace(s, old, new)
  if type(s) ~= "string" then
    handle_error("replace", "Expected 's' to be a string, got " .. type(s), "Pass three strings, e.g. string_utils.replace('hello', 'l', 'r')")
    return ""
  end
  if type(old) ~= "string" then
    handle_error("replace", "Expected 'old' to be a string, got " .. type(old), "Pass a string pattern, e.g. string_utils.replace('hello', 'l', 'r')")
    return s
  end
  return s:gsub(old, new)
end

function string_utils.count(s, pattern)
  local _, n = s:gsub(pattern, "")
  return n
end

function string_utils.is_empty(s)
  return s == nil or s == ""
end

function string_utils.pad_left(s, len, char)
  if type(s) ~= "string" then
    handle_error("pad_left", "Expected 's' to be a string, got " .. type(s), "Pass a string, a length, and optionally a char, e.g. string_utils.pad_left('hi', 5, '0')")
    return ""
  end
  if type(len) ~= "number" then
    handle_error("pad_left", "Expected 'len' to be a number, got " .. type(len), "Pass a number, e.g. string_utils.pad_left('hi', 5, '0')")
    return s
  end
  char = char or " "
  while #s < len do
    s = char .. s
  end
  return s
end

function string_utils.pad_right(s, len, char)
  if type(s) ~= "string" then
    handle_error("pad_right", "Expected 's' to be a string, got " .. type(s), "Pass a string, a length, and optionally a char, e.g. string_utils.pad_right('hi', 5, '0')")
    return ""
  end
  if type(len) ~= "number" then
    handle_error("pad_right", "Expected 'len' to be a number, got " .. type(len), "Pass a number, e.g. string_utils.pad_right('hi', 5, '0')")
    return s
  end
  char = char or " "
  while #s < len do
    s = s .. char
  end
  return s
end

function string_utils.center(s, len, char)
  char = char or " "
  while #s < len do
    s = char .. s
    if #s < len then
      s = s .. char
    end
  end
  return s
end

function string_utils.lines(s)
  local result = {}
  for line in s:gmatch("([^\n]*)\n?") do
    if line ~= "" or #result > 0 or #s == 0 then
      table.insert(result, line)
    end
  end
  if #result == 0 and #s == 0 then
    table.insert(result, "")
  end
  return result
end

function string_utils.first_char(s)
  return s:sub(1, 1)
end

function string_utils.last_char(s)
  return s:sub(-1)
end

function string_utils.char_at(s, i)
  return s:sub(i, i)
end

function string_utils.slugify(s)
  s = s:lower()
  s = s:gsub("[^%w%s-]", "")
  s = s:gsub("%s+", "-")
  s = s:gsub("-+", "-")
  s = s:gsub("^-", "")
  s = s:gsub("-$", "")
  return s
end

function string_utils.truncate(s, len, suffix)
  if type(s) ~= "string" then
    handle_error("truncate", "Expected 's' to be a string, got " .. type(s), "Pass a string and a length, e.g. string_utils.truncate('hello world', 5)")
    return ""
  end
  if type(len) ~= "number" or len < 0 then
    handle_error("truncate", "Expected 'len' to be a non-negative number, got " .. tostring(len), "Pass a number, e.g. string_utils.truncate('hello world', 5)")
    return s
  end
  if #s <= len then return s end
  suffix = suffix or "..."
  if len < #suffix then
    handle_error("truncate", "Length (" .. len .. ") is less than suffix length (" .. #suffix .. ")", "Use a larger length or shorter suffix")
    return suffix:sub(1, len)
  end
  return s:sub(1, len - #suffix) .. suffix
end

function string_utils.interpolate(s, t)
  if type(s) ~= "string" then
    handle_error("interpolate", "Expected 's' to be a string, got " .. type(s), "Pass a string and a table, e.g. string_utils.interpolate('$name is $age', {name='Bob', age=30})")
    return ""
  end
  if type(t) ~= "table" then
    handle_error("interpolate", "Expected 't' to be a table, got " .. type(t), "Pass a table of replacements, e.g. string_utils.interpolate('$name is $age', {name='Bob', age=30})")
    return s
  end
  return s:gsub("%$(%w+)", t)
end

function string_utils.words(s)
  local result = {}
  for word in s:gmatch("%S+") do
    table.insert(result, word)
  end
  return result
end

function string_utils.lines_count(s)
  local _, count = s:gsub("\n", "\n")
  return count + 1
end

function string_utils.byte_length(s)
  return #s
end

function string_utils.char_length(s)
  local _, n = s:gsub("[^\128-\191]", "")
  return n
end

function string_utils.capitalize(s)
  if #s == 0 then return s end
  return s:sub(1, 1):upper() .. s:sub(2):lower()
end

function string_utils.title_case(s)
  local result = {}
  for word in s:gmatch("%S+") do
    table.insert(result, word:sub(1, 1):upper() .. word:sub(2):lower())
  end
  return table.concat(result, " ")
end

function string_utils.swap_case(s)
  return s:gsub("%a", function(c)
    if c:lower() == c then return c:upper() else return c:lower() end
  end)
end

function string_utils.camel_case(s)
  local words = {}
  for w in s:gmatch("%w+") do
    table.insert(words, w)
  end
  local result = words[1]:lower()
  for i = 2, #words do
    result = result .. words[i]:sub(1, 1):upper() .. words[i]:sub(2):lower()
  end
  return result
end

function string_utils.snake_case(s)
  local result = s:lower()
  result = result:gsub("%s+", "_")
  result = result:gsub("-", "_")
  result = result:gsub("[^%w_]", "")
  return result
end

function string_utils.kebab_case(s)
  local result = s:lower()
  result = result:gsub("%s+", "-")
  result = result:gsub("_", "-")
  result = result:gsub("[^%w%-]", "")
  return result
end

function string_utils.dasherize(s)
  return string_utils.kebab_case(s)
end

function string_utils.pluralize(s)
  if s:sub(-1) == "s" or s:sub(-1) == "x" or s:sub(-2) == "ch" then
    return s .. "es"
  elseif s:sub(-1) == "y" and not s:sub(-2, -2):match("[aeiou]") then
    return s:sub(1, -2) .. "ies"
  end
  return s .. "s"
end

function string_utils.singularize(s)
  if s:sub(-3) == "ies" then
    return s:sub(1, -4) .. "y"
  elseif s:sub(-2) == "es" then
    return s:sub(1, -2)
  elseif s:sub(-1) == "s" then
    return s:sub(1, -2)
  end
  return s
end

function string_utils.ord(char)
  if type(char) ~= "string" then
    handle_error("ord", "Expected a string, got " .. type(char), "Pass a single character string, e.g. string_utils.ord('A')")
    return nil
  end
  return char:byte()
end

function string_utils.chr(code)
  if type(code) ~= "number" then
    handle_error("chr", "Expected a number, got " .. type(code), "Pass a byte code number, e.g. string_utils.chr(65)")
    return nil
  end
  if code < 0 or code > 255 then
    handle_error("chr", "Byte code must be between 0 and 255, got " .. code, "Pass a valid ASCII byte code")
    return nil
  end
  return string.char(code)
end

function string_utils.contains(s, substring)
  if type(s) ~= "string" then
    handle_error("contains", "Expected 's' to be a string, got " .. type(s), "Pass two strings, e.g. string_utils.contains('hello', 'ell')")
    return false
  end
  if type(substring) ~= "string" then
    handle_error("contains", "Expected 'substring' to be a string, got " .. type(substring), "Pass a string to search for")
    return false
  end
  return s:find(substring, 1, true) ~= nil
end

function string_utils.index_of(s, substring)
  if type(s) ~= "string" then
    handle_error("index_of", "Expected 's' to be a string, got " .. type(s), "Pass two strings, e.g. string_utils.index_of('hello', 'ell')")
    return nil
  end
  if type(substring) ~= "string" then
    handle_error("index_of", "Expected 'substring' to be a string, got " .. type(substring), "Pass a string to search for")
    return nil
  end
  local start, _ = s:find(substring, 1, true)
  return start
end

function string_utils.last_index_of(s, substring)
  if type(s) ~= "string" then
    handle_error("last_index_of", "Expected 's' to be a string, got " .. type(s), "Pass two strings, e.g. string_utils.last_index_of('hello', 'l')")
    return nil
  end
  if type(substring) ~= "string" then
    handle_error("last_index_of", "Expected 'substring' to be a string, got " .. type(substring), "Pass a string to search for")
    return nil
  end
  local last = nil
  local start = 1
  while true do
    local s_pos, _ = s:find(substring, start, true)
    if not s_pos then break end
    last = s_pos
    start = s_pos + 1
  end
  return last
end

function string_utils.remove(s, substring)
  if type(s) ~= "string" then
    handle_error("remove", "Expected 's' to be a string, got " .. type(s), "Pass two strings, e.g. string_utils.remove('hello', 'l')")
    return ""
  end
  if type(substring) ~= "string" then
    handle_error("remove", "Expected 'substring' to be a string, got " .. type(substring), "Pass a string pattern to remove")
    return s
  end
  return s:gsub(substring, "")
end

function string_utils.random(length, charset)
  if type(length) ~= "number" then
    handle_error("random", "Expected 'length' to be a number, got " .. type(length), "Pass a number, e.g. string_utils.random(8)")
    return ""
  end
  if length < 0 then
    handle_error("random", "'length' must be non-negative, got " .. length, "Pass a non-negative number")
    return ""
  end
  charset = charset or "abcdefghijklmnopqrstuvwxyz0123456789"
  if #charset == 0 then
    handle_error("random", "Charset is empty", "Pass a non-empty charset or omit it for the default")
    return ""
  end
  local result = {}
  for i = 1, length do
    table.insert(result, charset:sub(math.random(1, #charset), math.random(1, #charset)))
  end
  return table.concat(result)
end

function string_utils.mask(s, visible, char)
  if type(s) ~= "string" then
    handle_error("mask", "Expected 's' to be a string, got " .. type(s), "Pass a string, e.g. string_utils.mask('1234567890', 4)")
    return ""
  end
  visible = visible or 4
  char = char or "*"
  if #s <= visible then return s end
  return string.rep(char, #s - visible) .. s:sub(-visible)
end

function string_utils.ellipsis(s, max_len)
  if #s <= max_len then return s end
  return s:sub(1, max_len - 3) .. "..."
end

return string_utils
