return {
    {
        'williamboman/mason.nvim',
        opts = {},
    },
    {
        'williamboman/mason-lspconfig.nvim',
        dependencies = { 'williamboman/mason.nvim' },
        config = function()
            require('mason-lspconfig').setup({
                ensure_installed = {
                    'rust_analyzer',
                    'ts_ls',
                    'bashls',
                    'clangd',
                    'cssls',
                    'ansiblels',
                    'dockerls',
                    'docker_compose_language_service',
                    'pyright',
                    'lua_ls',
                    'elmls',
                },
            })
        end,
    },
    {
        'neovim/nvim-lspconfig',
        dependencies = { 'hrsh7th/cmp-nvim-lsp' },
        config = function()
            -- completion capabilities, applied to every server
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            vim.lsp.config('*', { capabilities = capabilities })

            vim.api.nvim_create_autocmd('LspAttach', {
                callback = function(args)
                    local opts = { buffer = args.buf, remap = false }
                    vim.keymap.set('n', '<leader>h', function() vim.lsp.buf.hover() end, opts)
                    vim.keymap.set('n', '<leader>d', function() vim.diagnostic.open_float() end, opts)
                    vim.keymap.set('n', '<leader>n', function() vim.diagnostic.goto_next() end, opts)
                    vim.keymap.set('n', '<leader>p', function() vim.diagnostic.goto_prev() end, opts)
                    vim.keymap.set('n', '<leader>ca', function() vim.lsp.buf.code_action() end, opts)
                    vim.keymap.set('n', '<leader>rn', function() vim.lsp.buf.rename() end, opts)
                    vim.keymap.set('n', '<leader>s', function() vim.lsp.buf.signature_help() end, opts)
                    vim.keymap.set('i', '<C-s>', function() vim.lsp.buf.signature_help() end, opts)
                    vim.keymap.set('n', '<leader>r', function()
                        require('lazy').load({ plugins = { 'telescope.nvim' } })
                        require('telescope.builtin').lsp_references()
                    end, opts)
                end,
            })

            vim.diagnostic.config({ virtual_text = true })

            -- configs come from nvim-lspconfig; enable the servers we use
            vim.lsp.config('ansiblels', {
                filetypes = { 'yaml' },
            })
            vim.lsp.enable({
                'rust_analyzer',
                'ts_ls',
                'bashls',
                'clangd',
                'cssls',
                'ansiblels',
                'dockerls',
                'docker_compose_language_service',
                'pyright',
                'lua_ls',
                'elmls',
            })

            vim.cmd([[autocmd BufWritePre * lua vim.lsp.buf.format()]])
        end,
    },
    {
        'nvimtools/none-ls.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            local null_ls = require('null-ls')
            null_ls.setup({
                sources = {
                    null_ls.builtins.formatting.black,
                },
            })
        end,
    },
}
