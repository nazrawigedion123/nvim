-- Leader keys (must be set before lazy.nvim loads plugins)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

-- Line numbers
opt.nu = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

-- Wrapping and column guide
opt.wrap = true
opt.colorcolumn = "80"

-- Files and persistent undo
opt.swapfile = false
opt.backup = false
opt.undodir = (vim.env.HOME or os.getenv("HOME")) .. "/.vim/undodir"
opt.undofile = true

-- Search
opt.hlsearch = false
opt.incsearch = true

-- UI and responsiveness
opt.termguicolors = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.isfname:append("@-@")
opt.updatetime = 50
