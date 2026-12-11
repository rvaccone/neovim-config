return {
	"rvaccone/wind.nvim",
	---@type WindConfig
	opts = {
		windows = {
			excluded = {
				filetypes = { "neo-tree", "netrw", "directory", "DiffviewFiles", "DiffviewFileHistory" },
			},
		},
	},
}
