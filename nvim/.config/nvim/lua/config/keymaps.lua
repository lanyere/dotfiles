-- clear search
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- window nav
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- cycle through buffers
vim.keymap.set("n", "<C-k>", "<cmd>bnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>bprev<CR>zz")

vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>")
vim.keymap.set("n", "<M-k>", "<cmd>cprev<CR>")
vim.keymap.set("n", "<M-o>", "<cmd>cope<CR>")
vim.keymap.set("n", "<M-q>", "<cmd>ccl<CR>")

-- Keep cursor centered when scrolling
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
-- Move selected line / block of text in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
-- better indenting
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")
-- paste over currently selected text without yanking it
vim.keymap.set("v", "p", '"_dp')
vim.keymap.set("v", "P", '"_dP')

-- cycle through buffers
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")

-- diagnostics
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

vim.keymap.set("n", "<leader>ee", function()
	require("telescope.builtin").diagnostics({ severity = vim.diagnostic.severity.ERROR })
end, { desc = "Show [D]iagnostics - [E]rrors only" })

vim.keymap.set("n", "<leader>ew", function()
	require("telescope.builtin").diagnostics({ severity = vim.diagnostic.severity.WARN })
end, { desc = "Show [D]iagnostics - [W]arnings only" })

vim.keymap.set("n", "<leader>eh", function()
	require("telescope.builtin").diagnostics({ severity = vim.diagnostic.severity.HINT })
end, { desc = "Show [D]iagnostics - [H]ints only" })

vim.keymap.set("n", "<leader>ei", function()
	require("telescope.builtin").diagnostics({ severity = vim.diagnostic.severity.INFO })
end, { desc = "Show [D]iagnostics - [I]nfo only" })

vim.keymap.set("n", "[e", function()
	vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR })
end, { desc = "Prev error" })

vim.keymap.set("n", "]e", function()
	vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR })
end, { desc = "Next error" })

-- Oil
vim.keymap.set("n", "<leader>i", function()
	require("oil").open()
end, { desc = "Open Oil File Explorer" })

-- go
vim.keymap.set("n", "<leader>gi", "<cmd>GoImports<CR>", { desc = "[F]ix Golang [I]mports" })

-- yank func
vim.keymap.set("n", "<leader>yf", "va{Voy", { desc = "[Y]ank [F]unction" })
vim.keymap.set("n", "<leader>ya", "ggVGY", { desc = "[Y]ank [A]ll" })

-- Add to your ~/.config/nvim/init.lua

local function add_status(icon)
	local line = vim.fn.getline(".")
	-- Remove existing status icon if present (anything in brackets at start)
	local cleaned = line:gsub("^%[.[^]]*%]%s*", "")
	local newline = "[" .. icon .. "] " .. cleaned
	vim.fn.setline(".", newline)
end

-- Keymaps for each status (adds icon to beginning of line)
vim.keymap.set("n", "<leader>ld", function()
	add_status("📝")
end, { desc = "Add list done status" })
vim.keymap.set("n", "<leader>lu", function()
	add_status("⭘")
end, { desc = "Add list undone status" })
vim.keymap.set("n", "<leader>li", function()
	add_status("⭐")
end, { desc = "Add list important status" })
vim.keymap.set("n", "<leader>lg", function()
	add_status("⚠️")
end, { desc = "Add list dangerous status" })
vim.keymap.set("n", "<leader>lp", function()
	add_status("⏰")
end, { desc = "Add list delayed/pending status" })
vim.keymap.set("n", "<leader>lq", function()
	add_status("❓")
end, { desc = "Add list question/waiting status" })

-- Interactive for lc (list change)
vim.keymap.set("n", "<leader>lc", function()
	local char = vim.fn.input("Status (d=done, u=undone, i=important, g=dangerous, p=pending, q=question): ")
	local icon_map = {
		d = "📝",
		u = "⭘",
		i = "⭐",
		g = "⚠️",
		p = "⏰",
		q = "❓",
	}
	if icon_map[char] then
		add_status(icon_map[char])
	else
		vim.notify("Invalid! Use d, u, i, g, p, q", vim.log.levels.WARN)
	end
end, { desc = "Interactive list status change" })

vim.keymap.set("n", "<leader>pe", function()
	vim.fn.setline(".", "['error_code' => 400, 'error_text' => 'Error']")
end, { desc = "Standard error array" })
