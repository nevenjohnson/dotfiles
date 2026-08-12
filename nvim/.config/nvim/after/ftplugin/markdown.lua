-- Only break lines at specific characters (whitespace, punctuation).
vim.opt_local.linebreak = true

-- Carry over indentation for wrapped portion.
vim.opt_local.breakindent = true

-- Additional indentation for list items.
vim.opt_local.breakindentopt = { "list:-1" }

-- Enable spellcheck. Non-floating windows have empty relative. Avoid enabling
-- in floating windows like LSP hover.
if vim.api.nvim_win_get_config(0).relative == "" then
	vim.opt_local.spell = true
end
