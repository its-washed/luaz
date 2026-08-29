local time_utils = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] time_utils." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

function time_utils.now()
  return os.time()
end

function time_utils.sleep(seconds)
  if type(seconds) ~= "number" then
    handle_error("sleep", "Expected a number, got " .. type(seconds), "Pass a number in seconds, e.g. time_utils.sleep(1)")
    return
  end
  if seconds < 0 then
    handle_error("sleep", "'seconds' must be non-negative, got " .. seconds, "Pass a non-negative number")
    return
  end
  local start = os.clock()
  while os.clock() - start < seconds do end
end

function time_utils.format(fmt, t)
  t = t or os.time()
  fmt = fmt or "%Y-%m-%d %H:%M:%S"
  return os.date(fmt, t)
end

function time_utils.today()
  return os.date("%Y-%m-%d")
end

function time_utils.now_24h()
  return os.date("%H:%M:%S")
end

function time_utils.timestamp()
  return os.date("%Y-%m-%d %H:%M:%S")
end

function time_units_utils()
  return {
    second = 1,
    minute = 60,
    hour = 3600,
    day = 86400,
    week = 604800,
  }
end

function time_utils.seconds_to(unit)
  local units = {
    seconds = 1,
    minutes = 60,
    hours = 3600,
    days = 86400,
    weeks = 604800,
  }
  return units[unit] or 1
end

function time_utils.from_seconds(seconds)
  local days = math.floor(seconds / 86400)
  seconds = seconds % 86400
  local hours = math.floor(seconds / 3600)
  seconds = seconds % 3600
  local minutes = math.floor(seconds / 60)
  seconds = seconds % 60
  return days, hours, minutes, seconds
end

function time_utils.format_duration(seconds)
  if seconds < 60 then
    return seconds .. "s"
  elseif seconds < 3600 then
    local m = math.floor(seconds / 60)
    local s = seconds % 60
    return m .. "m " .. s .. "s"
  elseif seconds < 86400 then
    local h = math.floor(seconds / 3600)
    seconds = seconds % 3600
    local m = math.floor(seconds / 60)
    local s = seconds % 60
    return h .. "h " .. m .. "m " .. s .. "s"
  else
    local d = math.floor(seconds / 86400)
    seconds = seconds % 86400
    local h = math.floor(seconds / 3600)
    seconds = seconds % 3600
    local m = math.floor(seconds / 60)
    local s = seconds % 60
    return d .. "d " .. h .. "h " .. m .. "m " .. s .. "s"
  end
end

function time_utils.iso8601(t)
  t = t or os.time()
  return os.date("!%Y-%m-%dT%H:%M:%SZ", t)
end

function time_utils.parse(date_str, fmt)
  fmt = fmt or "%Y-%m-%d"
  return os.date(fmt, date_str)
end

function time_utils.days_between(a, b)
  return math.floor(os.difftime(b, a) / 86400)
end

function time_utils.hours_between(a, b)
  return os.difftime(b, a) / 3600
end

function time_utils.minutes_between(a, b)
  return os.difftime(b, a) / 60
end

function time_utils.seconds_between(a, b)
  return os.difftime(b, a)
end

function time_utils.is_leap_year(year)
  year = year or tonumber(os.date("%Y"))
  return (year % 4 == 0 and year % 100 ~= 0) or year % 400 == 0
end

function time_utils.days_in_month(month, year)
  if type(month) ~= "number" then
    handle_error("days_in_month", "Expected 'month' to be a number, got " .. type(month), "Pass a month number (1-12), e.g. time_utils.days_in_month(2, 2024)")
    return nil
  end
  if month < 1 or month > 12 then
    handle_error("days_in_month", "Month must be between 1 and 12, got " .. month, "Pass a valid month number, e.g. time_utils.days_in_month(2, 2024)")
    return nil
  end
  local days = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
  year = year or tonumber(os.date("%Y"))
  if month == 2 and time_utils.is_leap_year(year) then
    return 29
  end
  return days[month]
end

function time_utils.stopwatch()
  local start = os.clock()
  return {
    elapsed = function()
      return os.clock() - start
    end,
    reset = function()
      start = os.clock()
    end,
    read = function()
      return os.clock() - start
    end,
  }
end

function time_utils.age(birth_date)
  if type(birth_date) ~= "number" then
    handle_error("age", "Expected 'birth_date' to be a timestamp (number), got " .. type(birth_date), "Pass an os.time() value, e.g. time_utils.age(os.time())")
    return nil
  end
  local now = os.time()
  local diff = os.difftime(now, birth_date)
  if diff < 0 then
    handle_error("age", "'birth_date' is in the future", "Pass a past timestamp")
    return nil
  end
  return math.floor(diff / 31557600)
end

function time_utils.day_of_year(t)
  t = t or os.time()
  return tonumber(os.date("%j", t))
end

function time_utils.week_number(t)
  t = t or os.time()
  return tonumber(os.date("%W", t))
end

function time_utils.month_name(t)
  t = t or os.time()
  return os.date("%B", t)
end

function time_utils.day_name(t)
  t = t or os.time()
  return os.date("%A", t)
end

function time_utils.is_weekend(t)
  t = t or os.time()
  local dow = tonumber(os.date("%w", t))
  return dow == 0 or dow == 6
end

function time_utils.countdown(target_time)
  local remaining = os.difftime(target_time, os.time())
  if remaining <= 0 then return "Time's up!" end
  return time_utils.format_duration(remaining)
end

return time_utils
