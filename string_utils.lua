local string_utils = {}

function string_utils.split(s, delimiter)
  local result = {}
  local pattern = delimiter or "%s+"
  for match in s:gmatch("[^" .. pattern .. "]+") do
    table.insert(result, match)
  end
  return result
end

function string_utils.trim(s)
  return s:match("^%s*(.-)%s*$")
end

function string_utils.upper(s)
  return s:upper()
end

function string_utils.lower(s)
  return s:lower()
end

function string_utils.reverse(s)
  return s:reverse()
end

function string_utils.starts_with(s, prefix)
  return s:sub(1, #prefix) == prefix
end

function string_utils.ends_with(s, suffix)
  return #s >= #suffix and s:sub(-#suffix) == suffix
end

function string_utils.repeat_str(s, n)
  return s:rep(n)
end

function string_utils.replace(s, old, new)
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
  char = char or " "
  while #s < len do
    s = char .. s
  end
  return s
end

function string_utils.pad_right(s, len, char)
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
  if #s <= len then return s end
  suffix = suffix or "..."
  return s:sub(1, len - #suffix) .. suffix
end

function string_utils.interpolate(s, t)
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
  return char:byte()
end

function string_utils.chr(code)
  return string.char(code)
end

function string_utils.contains(s, substring)
  return s:find(substring, 1, true) ~= nil
end

function string_utils.index_of(s, substring)
  local start, _ = s:find(substring, 1, true)
  return start
end

function string_utils.last_index_of(s, substring)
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
  return s:gsub(substring, "")
end

function string_utils.random(length, charset)
  charset = charset or "abcdefghijklmnopqrstuvwxyz0123456789"
  local result = {}
  for i = 1, length do
    table.insert(result, charset:sub(math.random(1, #charset), math.random(1, #charset)))
  end
  return table.concat(result)
end

function string_utils.mask(s, visible, char)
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
