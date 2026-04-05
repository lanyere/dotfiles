return {
	"coffebar/transfer.nvim",
	lazy = true,
	cmd = {
		"TransferInit",
		"DiffRemote",
		"TransferUpload",
		"TransferDownload",
		"TransferDirDiff",
		"TransferRepeat",
	},
	keys = {
		{ "<leader>tu", "<cmd>TransferUpload<cr>", desc = "Upload file" },
		{ "<leader>td", "<cmd>TransferDownload<cr>", desc = "Download file" },
		{ "<leader>tr", "<cmd>TransferRepeat<cr>", desc = "Repeat last transfer" },
		{ "<leader>tt", "<cmd>TransferDirDiff<cr>", desc = "Dir diff remote" },
	},
	opts = {},
}
