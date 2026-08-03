-- Helper function to shorten names.
local gh = function(x) return "https://github.com/" .. x end

-- Insall all desired plugins.
vim.pack.add({
	gh("nvim-treesitter/nvim-treesitter"),
	gh("neovim/nvim-lspconfig"),
	gh("mason-org/mason.nvim"),
	gh("catppuccin/nvim"), -- Unfortunately better than the built in version.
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
