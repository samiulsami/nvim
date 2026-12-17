---@type PluginSpec
return {
	src = "https://codeberg.org/trevorhauter/gitportal.nvim",
	config = function()
		local gitportal = require("gitportal")
		gitportal.setup({
			always_include_current_line = true, -- Include the current line in permalinks by default
		})
		-- No display (e.g. inside a container): there's no browser, so copy the link
		-- instead. clip_remote notifies "Copied link to system clipboard!".
		local has_display = vim.env.WAYLAND_DISPLAY or vim.env.DISPLAY
		vim.keymap.set(
			{ "n", "v" },
			"<leader>G",
			has_display and gitportal.to_remote or gitportal.clip_remote,
			{ desc = "Open (or copy) the current line or selection's Git web link" }
		)
	end,
}
