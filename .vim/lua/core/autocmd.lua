-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("YankHighlight", {clear = true}),
    -- vim.hl.hl_op replaces vim.hl.on_yank (deprecated in Neovim 0.13)
    callback = function() vim.hl.hl_op() end
})

-- Prose settings for markdown
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("MarkdownProse", {clear = true}),
    pattern = "markdown",
    callback = function()
        -- no whitespace markers (listchars from indent-blankline.lua)
        vim.opt_local.list = false
        -- wrap long lines between words, not mid-word
        vim.opt_local.linebreak = true
        -- wrapped bullet text lines up under the text, not under the bullet
        vim.opt_local.breakindentopt = "list:-1"
    end
})

-- No omnifunc autocmd needed: Neovim sets omnifunc to the LSP's when a server
-- attaches, so <C-x><C-o> already uses it.
