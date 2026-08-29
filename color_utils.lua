local color_utils = {}

local function handle_error(func_name, error_msg, fix_msg)
  print("[ERROR] color_utils." .. func_name .. ": " .. error_msg)
  print("[FIX] " .. fix_msg)
end

local codes = {
  reset = "\27[0m",
    
  aliceblue = {0.94117647058824, 0.97254901960784, 1},
    antiquewhite = {0.98039215686275, 0.92156862745098, 0.84313725490196},
    aqua = {0, 1, 1},
    aquamarine = {0.49803921568627, 1, 0.83137254901961},
    azure = {0.94117647058824, 1, 1},
    beige = {0.96078431372549, 0.96078431372549, 0.86274509803922},
    bisque = {1, 0.89411764705882, 0.76862745098039},
    black = {0, 0, 0},
    blanchedalmond = {1, 0.92156862745098, 0.80392156862745},
    blue = {0, 0, 1},
    blueviolet = {0.54117647058824, 0.16862745098039, 0.88627450980392},
    brown = {0.64705882352941, 0.16470588235294, 0.16470588235294},
    burlywood = {0.87058823529412, 0.72156862745098, 0.52941176470588},
    cadetblue = {0.37254901960784, 0.61960784313725, 0.62745098039216},
    chartreuse = {0.49803921568627, 1, 0},
    chocolate = {0.82352941176471, 0.41176470588235, 0.11764705882353},
    coral = {1, 0.49803921568627, 0.31372549019608},
    cornflowerblue = {0.3921568627451, 0.5843137254902, 0.92941176470588},
    cornsilk = {1, 0.97254901960784, 0.86274509803922},
    crimson = {0.86274509803922, 0.07843137254902, 0.23529411764706},
    cyan = {0, 1, 1},
    darkblue = {0, 0, 0.54509803921569},
    darkcyan = {0, 0.54509803921569, 0.54509803921569},
    darkgoldenrod = {0.72156862745098, 0.52549019607843, 0.043137254901961},
    darkgray = {0.66274509803922, 0.66274509803922, 0.66274509803922},
    darkgreen = {0, 0.3921568627451, 0},
    darkgrey = {0.66274509803922, 0.66274509803922, 0.66274509803922},
    darkkhaki = {0.74117647058824, 0.71764705882353, 0.41960784313725},
    darkmagenta = {0.54509803921569, 0, 0.54509803921569},
    darkolivegreen = {0.33333333333333, 0.41960784313725, 0.1843137254902},
    darkorange = {1, 0.54901960784314, 0},
    darkorchid = {0.6, 0.19607843137255, 0.8},
    darkred = {0.54509803921569, 0, 0},
    darksalmon = {0.91372549019608, 0.58823529411765, 0.47843137254902},
    darkseagreen = {0.56078431372549, 0.73725490196078, 0.56078431372549},
    darkslateblue = {0.28235294117647, 0.23921568627451, 0.54509803921569},
    darkslategray = {0.1843137254902, 0.30980392156863, 0.30980392156863},
    darkslategrey = {0.1843137254902, 0.30980392156863, 0.30980392156863},
    darkturquoise = {0, 0.8078431372549, 0.81960784313725},
    darkviolet = {0.58039215686275, 0, 0.82745098039216},
    deeppink = {1, 0.07843137254902, 0.57647058823529},
    deepskyblue = {0, 0.74901960784314, 1},
    dimgray = {0.41176470588235, 0.41176470588235, 0.41176470588235},
    dimgrey = {0.41176470588235, 0.41176470588235, 0.41176470588235},
    dodgerblue = {0.11764705882353, 0.56470588235294, 1},
    firebrick = {0.69803921568627, 0.13333333333333, 0.13333333333333},
    floralwhite = {1, 0.98039215686275, 0.94117647058824},
    forestgreen = {0.13333333333333, 0.54509803921569, 0.13333333333333},
    fuchsia = {1, 0, 1},
    gainsboro = {0.86274509803922, 0.86274509803922, 0.86274509803922},
    ghostwhite = {0.97254901960784, 0.97254901960784, 1},
    gold = {1, 0.84313725490196, 0},
    goldenrod = {0.85490196078431, 0.64705882352941, 0.12549019607843},
    gray = {0.50196078431373, 0.50196078431373, 0.50196078431373},
    green = {0, 0.50196078431373, 0},
    greenyellow = {0.67843137254902, 1, 0.1843137254902},
    grey = {0.50196078431373, 0.50196078431373, 0.50196078431373},
    honeydew = {0.94117647058824, 1, 0.94117647058824},
    hotpink = {1, 0.41176470588235, 0.70588235294118},
    indianred = {0.80392156862745, 0.36078431372549, 0.36078431372549},
    indigo = {0.29411764705882, 0, 0.50980392156863},
    ivory = {1, 1, 0.94117647058824},
    khaki = {0.94117647058824, 0.90196078431373, 0.54901960784314},
    lavender = {0.90196078431373, 0.90196078431373, 0.98039215686275},
    lavenderblush = {1, 0.94117647058824, 0.96078431372549},
    lawngreen = {0.48627450980392, 0.98823529411765, 0},
    lemonchiffon = {1, 0.98039215686275, 0.80392156862745},
    lightblue = {0.67843137254902, 0.84705882352941, 0.90196078431373},
    lightcoral = {0.94117647058824, 0.50196078431373, 0.50196078431373},
    lightcyan = {0.87843137254902, 1, 1},
    lightgoldenrodyellow = {0.98039215686275, 0.98039215686275, 0.82352941176471},
    lightgray = {0.82745098039216, 0.82745098039216, 0.82745098039216},
    lightgreen = {0.56470588235294, 0.93333333333333, 0.56470588235294},
    lightgrey = {0.82745098039216, 0.82745098039216, 0.82745098039216},
    lightpink = {1, 0.71372549019608, 0.75686274509804},
    lightsalmon = {1, 0.62745098039216, 0.47843137254902},
    lightseagreen = {0.12549019607843, 0.69803921568627, 0.66666666666667},
    lightskyblue = {0.52941176470588, 0.8078431372549, 0.98039215686275},
    lightslategray = {0.46666666666667, 0.53333333333333, 0.6},
    lightslategrey = {0.46666666666667, 0.53333333333333, 0.6},
    lightsteelblue = {0.69019607843137, 0.76862745098039, 0.87058823529412},
    lightyellow = {1, 1, 0.87843137254902},
    lime = {0, 1, 0},
    limegreen = {0.19607843137255, 0.80392156862745, 0.19607843137255},
    linen = {0.98039215686275, 0.94117647058824, 0.90196078431373},
    magenta = {1, 0, 1},
    maroon = {0.50196078431373, 0, 0},
    mediumaquamarine = {0.4, 0.80392156862745, 0.66666666666667},
    mediumblue = {0, 0, 0.80392156862745},
    mediumorchid = {0.72941176470588, 0.33333333333333, 0.82745098039216},
    mediumpurple = {0.57647058823529, 0.43921568627451, 0.85882352941176},
    mediumseagreen = {0.23529411764706, 0.70196078431373, 0.44313725490196},
    mediumslateblue = {0.48235294117647, 0.4078431372549, 0.93333333333333},
    mediumspringgreen = {0, 0.98039215686275, 0.60392156862745},
    mediumturquoise = {0.28235294117647, 0.81960784313725, 0.8},
    mediumvioletred = {0.78039215686275, 0.082352941176471, 0.52156862745098},
    midnightblue = {0.098039215686275, 0.098039215686275, 0.43921568627451},
    mintcream = {0.96078431372549, 1, 0.98039215686275},
    mistyrose = {1, 0.89411764705882, 0.88235294117647},
    moccasin = {1, 0.89411764705882, 0.70980392156863},
    navajowhite = {1, 0.87058823529412, 0.67843137254902},
    navy = {0, 0, 0.50196078431373},
    oldlace = {0.9921568627451, 0.96078431372549, 0.90196078431373},
    olive = {0.50196078431373, 0.50196078431373, 0},
    olivedrab = {0.41960784313725, 0.55686274509804, 0.13725490196078},
    orange = {1, 0.64705882352941, 0},
    orangered = {1, 0.27058823529412, 0},
    orchid = {0.85490196078431, 0.43921568627451, 0.83921568627451},
    palegoldenrod = {0.93333333333333, 0.90980392156863, 0.66666666666667},
    palegreen = {0.59607843137255, 0.9843137254902, 0.59607843137255},
    paleturquoise = {0.68627450980392, 0.93333333333333, 0.93333333333333},
    palevioletred = {0.85882352941176, 0.43921568627451, 0.57647058823529},
    papayawhip = {1, 0.93725490196078, 0.83529411764706},
    peachpuff = {1, 0.85490196078431, 0.72549019607843},
    peru = {0.80392156862745, 0.52156862745098, 0.24705882352941},
    pink = {1, 0.75294117647059, 0.79607843137255},
    plum = {0.86666666666667, 0.62745098039216, 0.86666666666667},
    powderblue = {0.69019607843137, 0.87843137254902, 0.90196078431373},
    purple = {0.50196078431373, 0, 0.50196078431373},
    red = {1, 0, 0},
    rosybrown = {0.73725490196078, 0.56078431372549, 0.56078431372549},
    royalblue = {0.25490196078431, 0.41176470588235, 0.88235294117647},
    saddlebrown = {0.54509803921569, 0.27058823529412, 0.074509803921569},
    salmon = {0.98039215686275, 0.50196078431373, 0.44705882352941},
    sandybrown = {0.95686274509804, 0.64313725490196, 0.37647058823529},
    seagreen = {0.18039215686275, 0.54509803921569, 0.34117647058824},
    seashell = {1, 0.96078431372549, 0.93333333333333},
    sienna = {0.62745098039216, 0.32156862745098, 0.17647058823529},
    silver = {0.75294117647059, 0.75294117647059, 0.75294117647059},
    skyblue = {0.52941176470588, 0.8078431372549, 0.92156862745098},
    slateblue = {0.4156862745098, 0.35294117647059, 0.80392156862745},
    slategray = {0.43921568627451, 0.50196078431373, 0.56470588235294},
    slategrey = {0.43921568627451, 0.50196078431373, 0.56470588235294},
    snow = {1, 0.98039215686275, 0.98039215686275},
    springgreen = {0, 1, 0.49803921568627},
    steelblue = {0.27450980392157, 0.50980392156863, 0.70588235294118},
    tan = {0.82352941176471, 0.70588235294118, 0.54901960784314},
    teal = {0, 0.50196078431373, 0.50196078431373},
    thistle = {0.84705882352941, 0.74901960784314, 0.84705882352941},
    tomato = {1, 0.38823529411765, 0.27843137254902},
    turquoise = {0.25098039215686, 0.87843137254902, 0.8156862745098},
    violet = {0.93333333333333, 0.50980392156863, 0.93333333333333},
    wheat = {0.96078431372549, 0.87058823529412, 0.70196078431373},
    white = {1, 1, 1},
    whitesmoke = {0.96078431372549, 0.96078431372549, 0.96078431372549},
    yellow = {1, 1, 0},
    yellowgreen = {0.60392156862745, 0.80392156862745, 0.19607843137255}
}

function color_utils.colorize(text, color)
  if type(text) ~= "string" then
    handle_error("colorize", "Expected 'text' to be a string, got " .. type(text), "Pass a string as the first argument, e.g. color_utils.colorize('hello', 'red')")
    return tostring(text)
  end
  local code = codes[color]
  if not code then
    handle_error("colorize", "Unknown color '" .. tostring(color) .. "'", "Use a valid color name like 'red', 'green', 'blue', 'yellow', etc.")
    return text
  end
  return code .. text .. codes.reset
end

function color_utils.red(text)
  if type(text) ~= "string" then handle_error("red", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.red('hello')") return tostring(text) end
  return color_utils.colorize(text, "red")
end
function color_utils.green(text)
  if type(text) ~= "string" then handle_error("green", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.green('hello')") return tostring(text) end
  return color_utils.colorize(text, "green")
end
function color_utils.yellow(text)
  if type(text) ~= "string" then handle_error("yellow", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.yellow('hello')") return tostring(text) end
  return color_utils.colorize(text, "yellow")
end
function color_utils.blue(text)
  if type(text) ~= "string" then handle_error("blue", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.blue('hello')") return tostring(text) end
  return color_utils.colorize(text, "blue")
end
function color_utils.magenta(text)
  if type(text) ~= "string" then handle_error("magenta", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.magenta('hello')") return tostring(text) end
  return color_utils.colorize(text, "magenta")
end
function color_utils.cyan(text)
  if type(text) ~= "string" then handle_error("cyan", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.cyan('hello')") return tostring(text) end
  return color_utils.colorize(text, "cyan")
end
function color_utils.white(text)
  if type(text) ~= "string" then handle_error("white", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.white('hello')") return tostring(text) end
  return color_utils.colorize(text, "white")
end
function color_utils.black(text)
  if type(text) ~= "string" then handle_error("black", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.black('hello')") return tostring(text) end
  return color_utils.colorize(text, "black")
end

function color_utils.bold(text)
  if type(text) ~= "string" then handle_error("bold", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.bold('hello')") return tostring(text) end
  return codes.bold .. text .. codes.reset
end
function color_utils.italic(text)
  if type(text) ~= "string" then handle_error("italic", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.italic('hello')") return tostring(text) end
  return codes.italic .. text .. codes.reset
end
function color_utils.underline(text)
  if type(text) ~= "string" then handle_error("underline", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.underline('hello')") return tostring(text) end
  return codes.underline .. text .. codes.reset
end
function color_utils.dim(text)
  if type(text) ~= "string" then handle_error("dim", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.dim('hello')") return tostring(text) end
  return codes.dim .. text .. codes.reset
end
function color_utils.strikethrough(text)
  if type(text) ~= "string" then handle_error("strikethrough", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.strikethrough('hello')") return tostring(text) end
  return codes.strikethrough .. text .. codes.reset
end
function color_utils.reverse(text)
  if type(text) ~= "string" then handle_error("reverse", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.reverse('hello')") return tostring(text) end
  return codes.reverse .. text .. codes.reset
end
function color_utils.blink(text)
  if type(text) ~= "string" then handle_error("blink", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.blink('hello')") return tostring(text) end
  return codes.blink .. text .. codes.reset
end
function color_utils.hidden(text)
  if type(text) ~= "string" then handle_error("hidden", "Expected a string, got " .. type(text), "Pass a string, e.g. color_utils.hidden('hello')") return tostring(text) end
  return codes.hidden .. text .. codes.reset
end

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
  if type(text) ~= "string" then
    handle_error("rainbow", "Expected 'text' to be a string, got " .. type(text), "Pass a string, e.g. color_utils.rainbow('hello')")
    return tostring(text)
  end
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
  if type(current) ~= "number" then
    handle_error("progress_bar", "Expected 'current' to be a number, got " .. type(current), "Pass a numeric current value, e.g. color_utils.progress_bar(5, 10)")
    return ""
  end
  if type(total) ~= "number" then
    handle_error("progress_bar", "Expected 'total' to be a number, got " .. type(total), "Pass a numeric total value, e.g. color_utils.progress_bar(5, 10)")
    return ""
  end
  if total == 0 then
    handle_error("progress_bar", "Division by zero: 'total' is 0", "Pass a non-zero total value")
    return ""
  end
  if current < 0 or current > total then
    handle_error("progress_bar", "'current' (" .. current .. ") is out of range [0, " .. total .. "]", "Ensure current is between 0 and total")
  end
  width = width or 20
  local filled = math.floor((current / total) * width)
  local bar = string.rep("=", filled) .. string.rep(" ", width - filled)
  local percent = math.floor((current / total) * 100)
  return codes.green .. "[" .. bar .. "] " .. percent .. "%" .. codes.reset
end

function color_utils.strip(text)
  if type(text) ~= "string" then
    handle_error("strip", "Expected 'text' to be a string, got " .. type(text), "Pass a string, e.g. color_utils.strip(colored_text)")
    return tostring(text)
  end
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
  if type(text) ~= "string" then
    handle_error("paint", "Expected 'text' to be a string, got " .. type(text), "Pass a string as the first argument, e.g. color_utils.paint('hello', 'red')")
    return tostring(text)
  end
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
