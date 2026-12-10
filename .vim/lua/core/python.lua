-- Find the Python environment of the project a buffer belongs to, so tools run
-- against the project's own Python (e.g. a uv-managed `.venv` on 3.15) instead
-- of whatever Python Mason happened to install them with.
local M = {}

--- The virtualenv for a buffer: the nearest `.venv` above the file (where uv
--- puts it), falling back to an activated `$VIRTUAL_ENV`.
---@param source? integer|string buffer number or file path (default: current buffer)
---@return string|nil
function M.venv(source)
    local root = vim.fs.root(source or 0, ".venv")
    if root then return vim.fs.joinpath(root, ".venv") end
    return vim.env.VIRTUAL_ENV
end

--- An executable from the buffer's virtualenv, if it is installed there,
--- e.g. `venv_bin("ruff")` after `uv add --dev ruff`.
---@param name string
---@param source? integer|string buffer number or file path (default: current buffer)
---@return string|nil
function M.venv_bin(name, source)
    local venv = M.venv(source)
    if not venv then return nil end
    local path = vim.fs.joinpath(venv, "bin", name)
    return vim.fn.executable(path) == 1 and path or nil
end

return M
