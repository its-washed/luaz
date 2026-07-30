local luaz = {}

math.randomseed(os.time())
math.random()
math.random()

luaz.table = require("luaz.table_utils")
luaz.string = require("luaz.string_utils")
luaz.math = require("luaz.math_utils")
luaz.types = require("luaz.types")
luaz.variables = require("luaz.variables")
luaz.io = require("luaz.io_utils")
luaz.time = require("luaz.time_utils")
luaz.color = require("luaz.color_utils")
luaz.random = require("luaz.random_utils")
luaz.fn = require("luaz.functional")
luaz.validate = require("luaz.validation_utils")

return luaz
