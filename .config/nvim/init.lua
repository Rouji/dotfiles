-- nvim 0.13 removed vim.tbl_islist; old plugins (telescope, nvim-cmp, ...) still call it
vim.tbl_islist = vim.tbl_islist or vim.islist

-- plugin that compiles/caches lua stuff for faster startup; optional
pcall(require, 'impatient')

require('keybinds')
require('options')
require('plugins')
require('colorscheme')
