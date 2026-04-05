return {
	{
		"rcarriga/nvim-notify",
		config = function()
			vim.notify = require("notify")
		end,
	},

	{
		"folke/todo-comments.nvim",
		event = "VimEnter",
		opts = { signs = false },
	},
}
