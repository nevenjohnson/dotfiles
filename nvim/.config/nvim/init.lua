-- Show terminal background color. Make this an autocommand so it applies when
-- changing colorschemes.
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		local groups = {
			"Normal",
			"NormalNC",
			"NormalFloat",
			"FloatBorder",
			"Pmenu", -- This is used with lsp popups.
			"PmenuBorder",
			"PmenuKind",
			"PmenuExtra",
		}
		for _, hl_group in ipairs(groups) do
			-- Use update = true to not override the foreground.
			vim.api.nvim_set_hl(0, hl_group, { bg = "none", update = true })
		end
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
vim.o.pumborder = "rounded" -- This is for popups like completions.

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

-- Default all folds to open.
vim.o.foldlevel = 99

-- Display signs in number column. Saves some screen space and prevents annoying
-- popping in/out of sign column.
vim.o.signcolumn = "number"

-- Enable LSP autocompletion. Much of this is borrowed from :h lsp-attach.
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local cli = assert(vim.lsp.get_client_by_id(ev.data.client_id))
		if cli:supports_method("textDocument/completion") then
			local chars = {}
			for i = 32, 126 do table.insert(chars, string.char(i)) end
			cli.server_capabilities.completionProvider.triggerCharacters = chars
			vim.lsp.completion.enable(
				true,
				cli.id,
				ev.buf,
				{
					autotrigger = true,
					-- Avoid columns in completion window being too long.
					convert = function(item)
						local abbr = item.label
						abbr = #abbr > 25 and abbr:sub(1, 24) .. "…" or abbr

						local menu = item.detail or ""
						menu = #menu > 25 and menu:sub(1, 24) .. "…" or menu

						return { abbr = abbr, menu = menu }
					end
				}
			)
			-- Prevent automatically selecting completions.
			vim.opt.completeopt:append("noselect")
			-- Remap tab to go through autocomplete when window is open.
			vim.keymap.set("i", "<Tab>", function()
				return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
			end, { expr = true })
			-- Shift tab is simpler because it doesn't do anything by default.
			vim.keymap.set("i", "<S-Tab>", "<C-p>")
		end
	end,
})

-- Configure size of completion popup.
vim.o.pumheight = 10
vim.o.pummaxwidth = 100

-- Load plugins script.
require("plugins")

-- Set colorscheme. Do this after plugins in case colorscheme comes from plugin.
vim.cmd.colorscheme("catppuccin")
