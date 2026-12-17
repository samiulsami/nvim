---@type PluginSpec
return {
	src = "https://github.com/nvim-treesitter/nvim-treesitter",
	version = "main",
	build = function()
		vim.cmd("TSUpdate")
	end,
	config = function()
		vim.filetype.add({
			extension = {
				gotmpl = "gotmpl",
			},
		})

		require("nvim-treesitter").install({
			"bash",
			"zsh",
			"fish",
			"editorconfig",
			"ssh_config",
			"ini",
			"diff",
			"dockerfile",
			"c",
			"cpp",
			"html",
			"lua",
			"luadoc",
			"json",
			"yaml",
			"make",
			"markdown",
			"markdown_inline",
			"query",
			"vim",
			"vimdoc",
			"go",
			"gomod",
			"gosum",
			"gotmpl",
			"gowork",
			"git_config",
			"git_rebase",
			"gitattributes",
			"gitcommit",
			"gitignore",
			"rust",
			"gotmpl",
		})

		vim.api.nvim_create_autocmd("FileType", {
			once = false,
			callback = function(args)
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
