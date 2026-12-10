local M = {
    {
        "neovim/nvim-lspconfig",
        event = "VeryLazy",
        config = function() require("core.plugins.lsp.lsp") end
    }, {
        -- Neovim API types/completion for lua_ls when editing this config
        -- (replaces neodev.nvim). Its blink.cmp source is set up in blink.lua.
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                -- luv types, only when `vim.uv` is used
                {path = "${3rd}/luv/library", words = {"vim%.uv"}}
            }
        }
    }
}

return M
