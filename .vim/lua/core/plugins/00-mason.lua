-- easy installation of lsps and integration with nvim
local settings = require("core.settings")

local M = {
    "mason-org/mason.nvim",
    version = "*",
    cmd = "Mason",
    dependencies = {"mason-org/mason-lspconfig.nvim", "neovim/nvim-lspconfig"},
    config = function()
        require("mason").setup({})
        require("mason-lspconfig").setup({
            ensure_installed = settings.mason_lspconfig_installer_ensure_installed,
            -- Don't start every installed server (that ran ruff and ts_ls on
            -- top of what's configured); lsp.lua enables the ones in settings.lua.
            automatic_enable = false
        })
    end
}

return M
