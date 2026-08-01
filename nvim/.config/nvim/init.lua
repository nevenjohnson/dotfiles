-- Show terminal background color.
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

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
