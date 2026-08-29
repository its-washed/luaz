local luaz = {}

local function handle_error(module, error_msg, fix_msg)
  print("[ERROR] luaz init - " .. module .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

math.randomseed(os.time())
math.random()
math.random()

local ok, result

ok, result = pcall(require, "luaz.table_utils")
if ok then luaz.table = result else handle_error("table_utils", "Failed to load: " .. tostring(result), "Check that table_utils.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.string_utils")
if ok then luaz.string = result else handle_error("string_utils", "Failed to load: " .. tostring(result), "Check that string_utils.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.math_utils")
if ok then luaz.math = result else handle_error("math_utils", "Failed to load: " .. tostring(result), "Check that math_utils.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.types")
if ok then luaz.types = result else handle_error("types", "Failed to load: " .. tostring(result), "Check that types.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.variables")
if ok then luaz.variables = result else handle_error("variables", "Failed to load: " .. tostring(result), "Check that variables.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.io_utils")
if ok then luaz.io = result else handle_error("io_utils", "Failed to load: " .. tostring(result), "Check that io_utils.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.time_utils")
if ok then luaz.time = result else handle_error("time_utils", "Failed to load: " .. tostring(result), "Check that time_utils.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.color_utils")
if ok then luaz.color = result else handle_error("color_utils", "Failed to load: " .. tostring(result), "Check that color_utils.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.random_utils")
if ok then luaz.random = result else handle_error("random_utils", "Failed to load: " .. tostring(result), "Check that random_utils.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.functional")
if ok then luaz.fn = result else handle_error("functional", "Failed to load: " .. tostring(result), "Check that functional.lua exists and has no syntax errors") end

ok, result = pcall(require, "luaz.validation_utils")
if ok then luaz.validate = result else handle_error("validation_utils", "Failed to load: " .. tostring(result), "Check that validation_utils.lua exists and has no syntax errors") end

return luaz
