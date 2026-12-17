---@type PluginSpec
return {
	src = "https://github.com/mfussenegger/nvim-lint",
	config = function()
		require("lint").linters_by_ft = {
			go = { "golangcilint" },
			bash = { "shellcheck" },
			rust = { "clippy" },
		}
		vim.keymap.set("n", "<leader>L", function()
			if not vim.bo.modifiable then
				vim.notify("[Cannot Lint file]", vim.log.levels.WARN)
				return
			end
			vim.notify("[Linting]", vim.log.levels.INFO)
			require("lint").try_lint()
		end, { noremap = true, silent = true, desc = "Run linters" })
	end,
}
