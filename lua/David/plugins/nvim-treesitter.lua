return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false, -- main branch doesn't support lazy-loading
		build = ":TSUpdate",
		config = function()
			-- install parsers (lua, vim, vimdoc, markdown, markdown_inline ship with Neovim)
			require("nvim-treesitter").install({
				"json",
				"javascript",
				"typescript",
				"go",
				"tsx",
				"yaml",
				"html",
				"css",
				"svelte",
				"python",
				"bash",
			})

			-- enable highlighting and indentation per buffer
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
				callback = function(args)
					if pcall(vim.treesitter.start, args.buf) then
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		lazy = false,
	},
	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
}
