local M = {
    "stevearc/conform.nvim",
    event = "VeryLazy",
    config = function()
        -- Use the project's own ruff from its .venv when it has one, so
        -- formatting matches the version the project pins; else Mason's.
        local python = require("core.python")
        local ruff = function(_, ctx)
            return python.venv_bin("ruff", ctx.buf) or "ruff"
        end

        require("conform").setup({
            -- use the LSP's formatter for filetypes with none configured below
            default_format_opts = {lsp_format = "fallback"},
            formatters = {
                ruff_format = {command = ruff},
                ruff_organize_imports = {command = ruff}
            },
            formatters_by_ft = {
                lua = {"lua-format", "stylua", stop_after_first = true},
                python = {"ruff_format", "ruff_organize_imports"},
                -- run only first available
                javascript = {"prettierd", "prettier", stop_after_first = true},
                yaml = {"prettierd", "prettier", stop_after_first = true},
                go = {"gofmt"}
            }
        })
        -- `gq` formats with conform (was an invalid expression, so Vim silently
        -- fell back to plain line wrapping)
        vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
    end
}

return M
