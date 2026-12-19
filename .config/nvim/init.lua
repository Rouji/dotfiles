-- nvim 0.13 removed vim.tbl_islist; some plugins (mason, nvim-cmp, plenary) still call it
vim.tbl_islist = vim.tbl_islist or vim.islist

-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({ 'git', 'clone', '--filter=blob:none', 'https://github.com/folke/lazy.nvim', '--branch=stable', lazypath })
end
vim.opt.rtp:prepend(lazypath)

require('keybinds')
require('options')

require('lazy').setup({
    spec = { { import = 'plugins' } },
})
