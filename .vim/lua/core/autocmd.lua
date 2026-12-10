-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("YankHighlight", {clear = true}),
    -- vim.hl.hl_op replaces vim.hl.on_yank (deprecated in Neovim 0.13)
    callback = function() vim.hl.hl_op() end
})

-- No omnifunc autocmd needed: Neovim sets omnifunc to the LSP's when a server
-- attaches, so <C-x><C-o> already uses it.
