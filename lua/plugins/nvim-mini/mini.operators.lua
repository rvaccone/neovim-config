-- Setup localized vim variables
local cmd = vim.cmd
local o = vim.o

local function evaluate_operator(type)
	require("mini.operators").evaluate(type)
end

return {
	"nvim-mini/mini.operators",
	version = false,
	opts = {
		-- Evaluate text and replace with output
		evaluate = {
			prefix = "", -- Will be defined in the corresponding keymap file
		},

		-- Exchange text regions
		exchange = {
			prefix = "",
		},

		-- Multiply (duplicate) text
		multiply = {
			prefix = "",
		},

		-- Replace text with register
		replace = {
			prefix = "",
		},

		-- Sort text
		sort = {
			prefix = "",
		},
	},
	keys = function()
		local lazy_key = require("utils.keymap").lazy_key

		return {
			lazy_key("<leader>=", function()
				o.operatorfunc = evaluate_operator
				return "g@"
			end, "Evaluate (operator)", { expr = true }),

			lazy_key("<leader>==", function()
				o.operatorfunc = evaluate_operator
				cmd.normal({ args = { "0g@$" }, bang = true })
			end, "Evaluate current line"),
		}
	end,
}
