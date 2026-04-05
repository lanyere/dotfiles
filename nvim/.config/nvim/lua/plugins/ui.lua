return {
	{
		"shaunsingh/nord.nvim",
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("nord")
		end,
	},

	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("bufferline").setup({})
		end,
	},

	{
		"stevearc/oil.nvim",
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {
			default_file_explorer = true, -- Полностью заменить netrw
			view_options = {
				show_hidden = true, -- Показывать скрытые файлы типа .gitignore
			},
			keymaps = {
				["q"] = "actions.close", -- q чтобы выйти
				["<CR>"] = "actions.select", -- Enter чтобы открыть
				["-"] = "actions.parent", -- "-" чтобы подняться на уровень выше
				["_"] = "actions.open_cwd", -- Shift + - чтобы открыть cwd
			},
		},
		dependencies = { "nvim-mini/mini.icons" },
	},
}
