local python = require("core.python")
local settings = require("core.settings")

-- Only enable logging if necessary. It can cause slow performance when file grows too big.
-- https://github.com/LazyVim/LazyVim/discussions/326#discussioncomment-11454517
vim.lsp.log.set_level("off")

-- we disable the providers because mason takes care of it
-- mason takes care of the setup of the lsp.
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

-- this needs to be called before setting up lsps
-- to ensure the right config is available.
require("mason").setup()

-- Shared by every server: blink's completion capabilities. Requiring blink
-- here also loads it before the first server starts (it's lazy on InsertEnter).
local has_blink, blink = pcall(require, "blink.cmp")
if has_blink then
    vim.lsp.config("*", {capabilities = blink.get_lsp_capabilities()})
end

vim.lsp.config("yamlls", {
    -- don't complain about key ordering in yaml
    settings = {yaml = {keyOrdering = false}}
})

vim.lsp.config("protols", {
    on_attach = function(client, _)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
    end,
    init_options = {include_paths = {"proto/vendor", "proto/schemas"}}
})

-- Python: ruff (lint diagnostics + code actions) and one type checker, picked
-- in settings.lua. root_markers come from nvim-lspconfig, so the project root
-- is found per buffer, and both find the project's .venv (and with it the
-- Python version, e.g. a uv project's 3.15) on their own.

-- Start a server from the project's .venv when the project pins the tool
-- (e.g. `uv add --dev ruff`), so it matches CI; else use Mason's.
local function venv_cmd(name, ...)
    local args = {...}
    return function(dispatchers, config)
        -- a path inside the root, so the .venv search starts at the root itself
        local from = config.root_dir and vim.fs.joinpath(config.root_dir, "_") or 0
        local bin = python.venv_bin(name, from) or name
        return vim.lsp.rpc.start(vim.list_extend({bin}, args), dispatchers,
                                 {cwd = config.cmd_cwd, env = config.cmd_env})
    end
end

vim.lsp.config("ruff", {cmd = venv_cmd("ruff", "server")})

local function type_checker_attach(client, _)
    -- ruff formats (via conform), treesitter highlights
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
    client.server_capabilities.semanticTokensProvider = nil
end

vim.lsp.config("pyrefly", {
    cmd = venv_cmd("pyrefly", "lsp"),
    on_attach = type_checker_attach,
    -- Pyrefly hides type errors in projects without a pyrefly config
    -- (typeCheckingMode "auto"); show them everywhere.
    settings = {python = {pyrefly = {typeCheckingMode = "default"}}}
})

vim.lsp.config("ty", {
    cmd = venv_cmd("ty", "server"),
    on_attach = type_checker_attach,
    settings = {
        ty = {
            -- You can override TOML settings here if needed
            -- diagnosticMode = "openFilesOnly"
        }
    }
})

-- Start exactly the servers listed in settings.lua. (00-mason.lua stops
-- mason-lspconfig from also starting every other server Mason has installed.)
vim.lsp.enable(settings.mason_lspconfig_installer_ensure_installed)

-- (diagnostic display settings are in core/options.lua)
