local color_utils = {}

local codes = {
  reset = "\27[0m",

  black = "\27[30m",
  red = "\27[31m",
  green = "\27[32m",
  yellow = "\27[33m",
  blue = "\27[34m",
  magenta = "\27[35m",
  cyan = "\27[36m",
  white = "\27[37m",

  bright_black = "\27[90m",
  bright_red = "\27[91m",
  bright_green = "\27[92m",
  bright_yellow = "\27[93m",
  bright_blue = "\27[94m",
  bright_magenta = "\27[95m",
  bright_cyan = "\27[96m",
  bright_white = "\27[97m",

  bg_black = "\27[40m",
  bg_red = "\27[41m",
  bg_green = "\27[42m",
  bg_yellow = "\27[43m",
  bg_blue = "\27[44m",
  bg_magenta = "\27[45m",
  bg_cyan = "\27[46m",
  bg_white = "\27[47m",

  bold = "\27[1m",
  dim = "\27[2m",
  italic = "\27[3m",
  underline = "\27[4m",
  blink = "\27[5m",
  reverse = "\27[7m",
  hidden = "\27[8m",
  strikethrough = "\27[9m",
}

function color_utils.colorize(text, color)
  local code = codes[color]
  if not code then return text end
  return code .. text .. codes.reset
end

function color_utils.red(text) return color_utils.colorize(text, "red") end
function color_utils.green(text) return color_utils.colorize(text, "green") end
function color_utils.yellow(text) return color_utils.colorize(text, "yellow") end
function color_utils.blue(text) return color_utils.colorize(text, "blue") end
function color_utils.magenta(text) return color_utils.colorize(text, "magenta") end
function color_utils.cyan(text) return color_utils.colorize(text, "cyan") end
function color_utils.white(text) return color_utils.colorize(text, "white") end
function color_utils.black(text) return color_utils.colorize(text, "black") end

function color_utils.bold(text) return codes.bold .. text .. codes.reset end
function color_utils.italic(text) return codes.italic .. text .. codes.reset end
function color_utils.underline(text) return codes.underline .. text .. codes.reset end
function color_utils.dim(text) return codes.dim .. text .. codes.reset end
function color_utils.strikethrough(text) return codes.strikethrough .. text .. codes.reset end
function color_utils.reverse(text) return codes.reverse .. text .. codes.reset end
function color_utils.blink(text) return codes.blink .. text .. codes.reset end
function color_utils.hidden(text) return codes.hidden .. text .. codes.reset end

function color_utils.error(text)
  return codes.bold .. codes.red .. "[ERROR] " .. text .. codes.reset
end

function color_utils.warning(text)
  return codes.yellow .. "[WARN] " .. text .. codes.reset
end

function color_utils.success(text)
  return codes.green .. "[OK] " .. text .. codes.reset
end

function color_utils.info(text)
  return codes.blue .. "[INFO] " .. text .. codes.reset
end

function color_utils.rainbow(text)
  local colors = {"red", "yellow", "green", "cyan", "blue", "magenta"}
  local result = {}
  for i = 1, #text do
    local char = text:sub(i, i)
    local color = colors[((i - 1) % #colors) + 1]
    table.insert(result, color_utils.colorize(char, color))
  end
  return table.concat(result)
end

function color_utils.progress_bar(current, total, width)
  width = width or 20
  local filled = math.floor((current / total) * width)
  local bar = string.rep("=", filled) .. string.rep(" ", width - filled)
  local percent = math.floor((current / total) * 100)
  return codes.green .. "[" .. bar .. "] " .. percent .. "%" .. codes.reset
end

function color_utils.strip(text)
  return text:gsub("\27%[%d+;?%d*m", "")
end

function color_utils.supports_color()
  if os.getenv("NO_COLOR") then return false end
  if os.getenv("TERM") == "dumb" then return false end
  if os.getenv("TERM") then return true end
  if os.getenv("ConEmuANSI") == "ON" then return true end
  if os.getenv("ANSICON") then return true end
  return false
end

function color_utils.paint(text, fg, bg, styles)
  local result = text
  if fg then
    local code = codes[fg]
    if code then result = code .. result end
  end
  if bg then
    local code = codes["bg_" .. bg]
    if code then result = code .. result end
  end
  if styles then
    if type(styles) == "table" then
      for _, style in ipairs(styles) do
        local code = codes[style]
        if code then result = code .. result end
      end
    end
  end
  return result .. codes.reset
end

return color_utils
