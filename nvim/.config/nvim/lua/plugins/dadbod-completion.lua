 return {
	"kristijanhusak/vim-dadbod-completion",
	dependencies = { "tpope/vim-dadbod" },
	ft = { "sql", "mysql", "plsql" }, -- только для SQL файлов
	config = function()
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "sql", "mysql", "plsql" },
			callback = function()
				require("cmp").setup.buffer({
					sources = {
						{ name = "vim-dadbod-completion" },
						{ name = "buffer" }, -- вот это TJ и показывал
					},
				})
			end,
		})
	end,
}
