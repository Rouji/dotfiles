return {
    'hoob3rt/lualine.nvim',
    config = function()
        require('lualine').setup({
            options = {
                theme = 'gruvbox',
                extensions = { 'fugitive' },
            },
        })
    end,
}
