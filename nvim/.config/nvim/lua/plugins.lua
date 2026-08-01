-- Helper function to shorten names.
local gh = function(x) return "https://github.com/" .. x end

-- Insall all desired plugins.
vim.pack.add({
	gh("nvim-treesitter/nvim-treesitter"),
})

-- Per-plugin configuration.

-- Install relevant treesitter parsers.
require("nvim-treesitter").install({ "cpp", "python", })
