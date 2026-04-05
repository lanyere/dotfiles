return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	main = "nvim-treesitter.configs", -- Sets main module to use for opts
	opts = {
		ensure_installed = {
			"bash",
			"c",
			"diff",
			"html",
			"go",
			"php",
			"lua",
			"json",
			"luadoc",
			"markdown",
			"markdown_inline",
			"query",
			"vim",
			"vimdoc",
		},
		auto_install = true,
		additional_vim_regex_highlighting = { "ruby" },
		highlight = { enable = true },
		indent = { enable = true, disable = { "ruby" } },
	},
}
