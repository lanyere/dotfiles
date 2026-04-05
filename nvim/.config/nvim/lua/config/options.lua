-- ui
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.opt.signcolumn = "yes"

-- behavior
vim.opt.mouse = "a"
vim.opt.showmode = false
vim.opt.confirm = true
vim.opt.breakindent = true
vim.opt.foldlevel = 99
vim.opt.undofile = true

-- search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- splits
vim.opt.splitright = true
vim.opt.splitbelow = true

-- timing
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- chars
vim.opt.list = false
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- live substitute
vim.opt.inccommand = "split"

-- clipboard
vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)
