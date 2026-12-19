return {
    'nvim-telescope/telescope.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    cmd = 'Telescope',
    keys = {
        { '<leader>ff', function() require('telescope.builtin').find_files() end, desc = 'Find files' },
        { '<leader>fg', function() require('telescope.builtin').live_grep() end, desc = 'Live grep' },
        { '<leader>fb', function() require('telescope.builtin').buffers() end, desc = 'Buffers' },
        { '<leader>gr', function() require('telescope.builtin').lsp_references() end, desc = 'LSP references' },
        { '<leader>gd', function() require('telescope.builtin').lsp_definitions() end, desc = 'LSP definitions' },
        { '<leader>gt', function() require('telescope.builtin').lsp_type_definitions() end, desc = 'LSP type definitions' },
        { '<leader>gi', function() require('telescope.builtin').lsp_implementations() end, desc = 'LSP implementations' },
    },
    config = function()
        require('telescope').setup({
            defaults = {
                preview = {
                    treesitter = false,
                },
            },
        })
    end,
}
