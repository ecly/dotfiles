local settings = require("core.settings")

-- nvim-treesitter's `main` branch: the old `master` branch is frozen and
-- doesn't support Neovim 0.12+. On `main` the plugin only installs parsers and
-- queries; highlighting, folding and injections (e.g. code blocks in markdown)
-- are Neovim's own. Needs tree-sitter-cli >= 0.26.1 from Homebrew (not npm)
-- and a C compiler.
return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        lazy = false, -- doesn't support lazy-loading
        config = function()
            local ts = require("nvim-treesitter")
            ts.install(settings.treesitter_ensure_installed) -- no-op if installed

            local function start(buf, lang)
                if not vim.api.nvim_buf_is_valid(buf) then return end
                if not pcall(vim.treesitter.start, buf, lang) then return end
                for _, win in ipairs(vim.fn.win_findbuf(buf)) do
                    vim.wo[win][0].foldmethod = "expr"
                    vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                end
            end

            -- Highlight and fold with treesitter for every filetype that has a
            -- parser, installing a missing one first (like `auto_install` did).
            local available
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("core_treesitter", {clear = true}),
                callback = function(args)
                    local buf = args.buf
                    -- skip LSP hover windows and other scratch UI
                    local bt = vim.bo[buf].buftype
                    if bt == "nofile" or bt == "prompt" then return end

                    local lang = vim.treesitter.language.get_lang(args.match)
                    if not lang then return end
                    if vim.treesitter.language.add(lang) then
                        start(buf, lang)
                        return
                    end
                    available = available or ts.get_available()
                    if vim.tbl_contains(available, lang) then
                        ts.install(lang):await(vim.schedule_wrap(function()
                            start(buf, lang)
                        end))
                    end
                end
            })

            vim.api.nvim_set_hl(0, "@keyword.operator", {link = "Tag"})
        end
    }, {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        init = function()
            -- Python's ftplugin maps ]] [[ ]m [m etc. per buffer, which would
            -- shadow the motions below in Python files.
            vim.g.no_python_maps = true
        end,
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {lookahead = true},
                move = {set_jumps = true}
            })

            local select = require("nvim-treesitter-textobjects.select")
            for keys, capture in pairs({
                af = "@function.outer",
                ["if"] = "@function.inner",
                ac = "@class.outer",
                ic = "@class.inner"
            }) do
                vim.keymap.set({"x", "o"}, keys, function()
                    select.select_textobject(capture, "textobjects")
                end, {desc = capture})
            end

            local move = require("nvim-treesitter-textobjects.move")
            for fn, maps in pairs({
                goto_next_start = {["]m"] = "@function.outer", ["]]"] = "@class.outer"},
                goto_next_end = {["]M"] = "@function.outer", ["]["] = "@class.outer"},
                goto_previous_start = {["[m"] = "@function.outer", ["[["] = "@class.outer"},
                goto_previous_end = {["[M"] = "@function.outer", ["[]"] = "@class.outer"}
            }) do
                for keys, capture in pairs(maps) do
                    vim.keymap.set({"n", "x", "o"}, keys, function()
                        move[fn](capture, "textobjects")
                    end, {desc = fn .. " " .. capture})
                end
            end
        end
    }, {"nvim-treesitter/nvim-treesitter-context", opts = {max_lines = 3}}
}
