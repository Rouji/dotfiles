return {
    'ggml-org/llama.vim',
    event = 'VeryLazy',
    init = function()
        vim.g.llama_config = {
            show_info = false,
            auto_fim = true,
            keymap_fim_trigger = '', -- no insert-mode <leader> prefix, else every space waits timeoutlen
            endpoint_fim = 'http://127.0.0.1:8012/infill',
            model_fim = 'qwen2.5-coder-3b',
            keymap_fim_accept_full = '<C-y>',
            keymap_fim_accept_line = '<C-g>',
            keymap_fim_accept_word = '<C-j>',
            -- defaults (500/1000) abort before a hint renders on slow GPU hardware
            t_max_prompt_ms = 5000,
            t_max_predict_ms = 8000,
        }
    end,
}
