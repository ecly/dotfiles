local M = {}

M.theme = "gruvbox"

M.treesitter_ensure_installed = {
    "bash", "c", "c_sharp", "comment", "cpp", "css", "dockerfile",
    "elixir", "go", "haskell", "hcl", "html", "java", "javascript", "json",
    "latex", "lua", "markdown", "markdown_inline", "query", "python", "proto",
    "regex", "ruby", "rust", "toml", "typescript", "vim", "yaml", "terraform"
}
-- Python type checker / language server: "pyrefly" or "ty".
M.python_type_checker = "pyrefly"

-- LSP servers to install with Mason and start. Only these are started, even
-- if Mason has other servers installed.
M.mason_lspconfig_installer_ensure_installed = {
    "bashls", "dockerls", "elixirls", "jsonls", "marksman", "vtsls", "texlab",
    "lua_ls", "terraformls", "tflint", "gopls", "protols", "yamlls",
    -- Python
    "ruff", M.python_type_checker
}

-- Use the background of the terminal
vim.api.nvim_set_hl(0, "Normal", {bg = "none"})
vim.api.nvim_set_hl(0, "NormalFloat", {bg = "none"})

return M
