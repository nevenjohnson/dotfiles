-- Helper function to shorten names.
local gh = function(x) return "https://github.com/" .. x end

-- Insall all desired plugins.
vim.pack.add({
	gh("nvim-treesitter/nvim-treesitter"),
	gh("neovim/nvim-lspconfig"),
	gh("mason-org/mason.nvim"),
	gh("catppuccin/nvim"), -- Unfortunately better than the built in version.
	gh("ibhagwan/fzf-lua"),
	gh("tpope/vim-sleuth"),
})

-- Per-plugin configuration.

-- Install relevant treesitter parsers.
require("nvim-treesitter").install({ "cpp", "python", })

-- Enable relevant LSP servers. Configs are provided by nvim-lspconfig.
local servers = { "clangd", "lua_ls", "gopls", "rust_analyzer", "pyright" }
for _, server in ipairs(servers) do
	vim.lsp.enable(server)
end

-- Set up Mason. This is required per README.
require("mason").setup()

-- Set up fzf-lua.
local fzf = require("fzf-lua")
fzf.setup({
	fzf_colors = true, -- Make colorscheme match.
	defaults = {
		no_ignore = true,
	},
})

-- Keybinds for fzf-lua.
vim.keymap.set("n", "<Leader>ff", fzf.files)
vim.keymap.set("n", "<Leader>fg", fzf.live_grep)
vim.keymap.set("n", "<Leader>fp", fzf.oldfiles)
vim.keymap.set("n", "<Leader>fb", fzf.buffers)
vim.keymap.set("n", "<Leader>fa", fzf.builtin)
vim.keymap.set("n", "<Leader>fr", fzf.resume)
