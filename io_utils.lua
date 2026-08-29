local io_utils = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] io_utils." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

function io_utils.read_file(path)
  local file, err = io.open(path, "r")
  if not file then return nil, err end
  local content = file:read("*a")
  file:close()
  return content
end

function io_utils.write_file(path, content)
  if type(path) ~= "string" then
    handle_error("write_file", "Expected 'path' to be a string, got " .. type(path), "Pass a file path string, e.g. io_utils.write_file('file.txt', 'hello')")
    return false
  end
  if type(content) ~= "string" then
    handle_error("write_file", "Expected 'content' to be a string, got " .. type(content), "Pass a string, e.g. io_utils.write_file('file.txt', 'hello')")
    return false
  end
  local file, err = io.open(path, "w")
  if not file then
    handle_error("write_file", "Cannot open file '" .. path .. "' for writing: " .. tostring(err), "Check that the directory exists and you have write permissions")
    return false, err
  end
  file:write(content)
  file:close()
  return true
end

function io_utils.append_file(path, content)
  if type(path) ~= "string" then
    handle_error("append_file", "Expected 'path' to be a string, got " .. type(path), "Pass a file path string, e.g. io_utils.append_file('file.txt', 'line')")
    return false
  end
  if type(content) ~= "string" then
    handle_error("append_file", "Expected 'content' to be a string, got " .. type(content), "Pass a string, e.g. io_utils.append_file('file.txt', 'line')")
    return false
  end
  local file, err = io.open(path, "a")
  if not file then
    handle_error("append_file", "Cannot open file '" .. path .. "' for appending: " .. tostring(err), "Check that the file or directory exists and you have write permissions")
    return false, err
  end
  file:write(content)
  file:close()
  return true
end

function io_utils.read_lines(path)
  local content, err = io_utils.read_file(path)
  if not content then return nil, err end
  local lines = {}
  for line in content:gmatch("([^\r\n]*)\r?\n?") do
    table.insert(lines, line)
  end
  return lines
end

function io_utils.file_exists(path)
  local file = io.open(path, "r")
  if file then
    file:close()
    return true
  end
  return false
end

function io_utils.file_size(path)
  local content, err = io_utils.read_file(path)
  if not content then return nil, err end
  return #content
end

function io_utils.copy_file(source, dest)
  local content, err = io_utils.read_file(source)
  if not content then return false, err end
  return io_utils.write_file(dest, content)
end

function io_utils.delete_file(path)
  local ok, err = os.remove(path)
  if not ok then return false, err end
  return true
end

function io_utils.rename_file(old_path, new_path)
  local ok, err = os.rename(old_path, new_path)
  if not ok then return false, err end
  return true
end

function io_utils.read_stdin()
  return io.read()
end

function io_utils.read_stdin_number()
  local input = io.read()
  local n = tonumber(input)
  if n == nil then
    handle_error("read_stdin_number", "Input '" .. tostring(input) .. "' is not a valid number", "Enter a valid number from stdin")
    return nil
  end
  return n
end

function io_utils.prompt(question)
  io.write(question)
  io.flush()
  return io.read()
end

function io_utils.prompt_number(question)
  while true do
    local input = io_utils.prompt(question)
    local n = tonumber(input)
    if n then return n end
    print("Please enter a valid number.")
  end
end

function io_utils.prompt_yes_no(question)
  while true do
    local input = io_utils.prompt(question .. " (y/n): ")
    input = input:lower()
    if input == "y" or input == "yes" then return true end
    if input == "n" or input == "no" then return false end
    print("Please answer y or n.")
  end
end

function io_utils.extension(path)
  return path:match("^.+(%..+)$") or ""
end

function io_utils.filename(path)
  return path:match("^.+[\\/](.+)$") or path
end

function io_utils.basename(path)
  local name = io_utils.filename(path)
  return name:match("^(.+)%..+$") or name
end

function io_utils.dirname(path)
  local dir = path:match("^(.+)[\\/].+$")
  return dir or "."
end

function io_utils.join_paths(...)
  local parts = {...}
  if #parts == 0 then
    handle_error("join_paths", "No path parts provided", "Pass at least one path string, e.g. io_utils.join_paths('home', 'user', 'file.txt')")
    return ""
  end
  for i, part in ipairs(parts) do
    if type(part) ~= "string" then
      handle_error("join_paths", "Argument " .. i .. " is not a string, got " .. type(part), "All arguments must be strings")
      return ""
    end
  end
  local result = parts[1]
  for i = 2, #parts do
    local sep = result:match("[\\/]$") and "" or "/"
    result = result .. sep .. parts[i]
  end
  return result
end

function io_utils.list_dir(path)
  local handle = io.popen("ls \"" .. path .. "\" 2>/dev/null || dir \"" .. path .. "\" /b 2>nul")
  if not handle then return {} end
  local result = {}
  for entry in handle:lines() do
    table.insert(result, entry)
  end
  handle:close()
  return result
end

function io_utils.temp_file(extension)
  local name = os.tmpname()
  if extension then
    name = name .. extension
  end
  return name
end

function io_utils.count_lines(path)
  local lines, err = io_utils.read_lines(path)
  if not lines then return nil, err end
  return #lines
end

function io_utils.tail(path, n)
  local lines, err = io_utils.read_lines(path)
  if not lines then return nil, err end
  local start = math.max(1, #lines - n + 1)
  local result = {}
  for i = start, #lines do
    table.insert(result, lines[i])
  end
  return result
end

function io_utils.head(path, n)
  local lines, err = io_utils.read_lines(path)
  if not lines then return nil, err end
  local result = {}
  for i = 1, math.min(n, #lines) do
    table.insert(result, lines[i])
  end
  return result
end

return io_utils
