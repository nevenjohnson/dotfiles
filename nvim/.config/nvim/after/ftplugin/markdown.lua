-- Only break lines at specific characters (whitespace, punctuation).
vim.opt_local.linebreak = true

-- Carry over indentation for wrapped portion.
vim.opt_local.breakindent = true

-- Additional indentation for list items.
vim.opt_local.breakindentopt = { "list:-1" }

-- Enable spellcheck.
vim.opt_local.spell = true
