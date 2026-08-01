-- Show terminal background color. Make this an autocommand so it applies when
-- changing colorschemes.
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	end
})

-- Enable line numbers. Use both normal and relative numbers.
vim.o.number = true
vim.o.relativenumber = true

-- Set tabs to show as 4 spaces in width.
vim.o.tabstop = 4
-- Made indents (> and <, as well as pressing the tab key) 4 spaces in width.
vim.o.shiftwidth = 4

-- Give floating windows a rounded border so they stand out from the background.
vim.o.winborder = "rounded"
-- Make floating windows more seamless by matching highlight.
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

-- Autocmd for enabling treesitter in supported buffers.
vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		local language = vim.treesitter.language.get_lang(ev.match)
		if not vim.treesitter.language.add(language) then
			return
		end
		vim.treesitter.start()

		-- Enable treesitter folding.
		vim.opt_local.foldmethod = "expr"
		vim.opt_local.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
	end
})

-- Set colorscheme.
vim.cmd.colorscheme("catppuccin")

-- Default all folds to open.
vim.o.foldlevel = 99

-- Load plugins script.
require("plugins")
