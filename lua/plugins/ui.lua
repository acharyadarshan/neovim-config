return {
	{ -- colourscheme
		"rebelot/kanagawa.nvim",
		priority = 1000,
		config = function()
			require("kanagawa").setup({
				commentStyle = { italic = false },
				keywordStyle = { italic = false },
				statementStyle = { bold = true },
				theme = "wave",
			})
			vim.cmd.colorscheme("kanagawa")
		end,
	},

	{ -- simple statusline / ai / surround
		"echasnovski/mini.nvim",
		config = function()
			require("mini.ai").setup({ n_lines = 500 })
			require('mini.surround').setup({
				mappings = {
					add = 'sa',              -- Add surrounding
					delete = 'sd',           -- Delete surrounding
					find = 'sf',             -- Find surrounding (to the right)
					find_left = 'sF',        -- Find surrounding (to the left)
					highlight = 'sh',        -- Highlight surrounding
					replace = 'sr',          -- Replace surrounding
					update_n_lines = '',      -- Disable this entirely
				},
				   -- All custom surroundings without extra spaces
				custom_surroundings = {
					['('] = { output = { left = '(', right = ')' } },
					['['] = { output = { left = '[', right = ']' } },
					['{'] = { output = { left = '{', right = '}' } },
					[','] = { output = { left = ',', right = ',' } },
					["'"] = { output = { left = "'", right = "'" } },
					['"'] = { output = { left = '"', right = '"' } },
					['`'] = { output = { left = '`', right = '`' } },
				},
			})

			require("mini.statusline").setup({
				use_icons = vim.g.have_nerd_font,
				section_location = function()
					return "%2l:%-2v"
				end,
			})
		end,
	},

	{ -- highlight TODO / FIXME
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = false },	
		event = "VimEnter",
	},
}
