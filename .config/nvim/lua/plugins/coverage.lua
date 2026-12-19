return {
    'andythigpen/nvim-coverage',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
        require('coverage').setup({ commands = true })
    end,
}
