-- Setup localized vim variables
local cmd = vim.cmd
local fn = vim.fn
local log = vim.log
local trim = vim.trim
local v = vim.v

--- Run a git command and return its first line of output
---@param ... string arguments passed to git
---@return string|nil output the trimmed first line, or nil when the command fails
local function git_line(...)
	local out = fn.systemlist({ "git", ... })

	if v.shell_error ~= 0 or not out[1] then
		return nil
	end

	return trim(out[1])
end

--- Resolve the branch a review should be measured against
---@return string|nil ref a ref such as "upstream/main", or nil when none can be found
local function base_ref()
	for _, remote in ipairs({ "upstream", "origin" }) do
		local head = git_line("symbolic-ref", "--short", "refs/remotes/" .. remote .. "/HEAD")

		if head then
			return head
		end

		for _, branch in ipairs({ "main", "master" }) do
			local ref = remote .. "/" .. branch

			if git_line("rev-parse", "--verify", "--quiet", ref) then
				return ref
			end
		end
	end

	for _, branch in ipairs({ "main", "master" }) do
		if git_line("rev-parse", "--verify", "--quiet", branch) then
			return branch
		end
	end

	return nil
end

--- Open the diff UI on every change this branch has made since it left the base branch
---@return nil
local function review_branch()
	local base = base_ref()

	if not base then
		vim.notify("Diffview: found no base branch to review against", log.levels.WARN)
		return
	end

	vim.notify("Diffview: reviewing against " .. base, log.levels.INFO)
	cmd("DiffviewOpen " .. base .. "...HEAD --imply-local")
end

local panel_keymaps = {
	{ "n", "<leader>b", false },
	{ "n", "<leader>nt", "<cmd>DiffviewToggleFiles<cr>", { desc = "Toggle the file panel" } },
	{ "n", "<leader>0", "<cmd>DiffviewFocusFiles<cr>", { desc = "Focus the file panel" } },
}

return {
	"sindrets/diffview.nvim",
	lazy = true,
	cmd = {
		"DiffviewClose",
		"DiffviewFileHistory",
		"DiffviewFocusFiles",
		"DiffviewOpen",
		"DiffviewRefresh",
		"DiffviewToggleFiles",
	},
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		enhanced_diff_hl = true,
		keymaps = {
			view = panel_keymaps,
			file_panel = panel_keymaps,
			file_history_panel = panel_keymaps,
		},
	},
	keys = function()
		local lazy_key = require("utils.keymap").lazy_key

		return {
			lazy_key("<leader>ld", "<cmd>DiffviewOpen<cr>", "Open diff UI"),
			lazy_key("<leader>lb", review_branch, "Open diff UI for the branch"),
			lazy_key("<leader>lh", "<cmd>DiffviewFileHistory %<cr>", "Open file history UI"),
			lazy_key("<leader>lq", "<cmd>DiffviewClose<cr>", "Close diff UI"),
		}
	end,
}
