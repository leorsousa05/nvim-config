-- Opções básicas do editor
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.ignorecase = true
opt.smartcase = true
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.undofile = true
opt.updatetime = 250
opt.scrolloff = 8
opt.fillchars:append({ eob = " " }) -- esconde o "~" nas linhas vazias depois do fim do buffer
