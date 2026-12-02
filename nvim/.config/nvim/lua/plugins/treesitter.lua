return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	branch = "main",
	config = function()
		require('nvim-treesitter').install({ "c",
		"lua",
		"rust",
		"typescript",
		"svelte",
		"css",
		"bash",
		"comment",
		"python",
		"c_sharp",
		"diff",
		"dockerfile",
		"gitcommit",
		"html",
		"javascript",
		"jsdoc",
		"json",
		"markdown",
		"yaml" })
		vim.api.nvim_create_autocmd('FileType', {
			callback = function(args)
				pcall(vim.treesitter.start, args.buf)
			end,
		})

	end
}
