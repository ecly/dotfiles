return {
    'RRethy/vim-illuminate',
    config = function()
        require("illuminate").configure({
            -- no "treesitter": that provider needs nvim-treesitter's old
            -- `master` modules and finds nothing on `main`
            providers = {"lsp", "regex"},
            delay = 200,
            large_file_cutoff = 2000,
            large_file_overrides = {providers = {"lsp"}}
        })
    end
}
