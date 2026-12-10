-- quick fuzzy lookup of files
--
-- has() returns 0/1, and 0 is truthy in Lua, so compare explicitly
local FZF_BUILD_CMD = vim.fn.has('macunix') == 1 and "arch -arm64 make" or "make"
local M = {
    'nvim-telescope/telescope.nvim',
    event = "VeryLazy",
    dependencies = {
        'nvim-lua/plenary.nvim',
        {'nvim-telescope/telescope-fzf-native.nvim', build = FZF_BUILD_CMD}
    },
    config = function()
        -- Telescope settings
        local telescope = require('telescope')
        local actions = require('telescope.actions')
        telescope.setup {
            defaults = {
                mappings = {
                    i = {
                        ["<C-v>"] = actions.select_vertical,
                        ["<C-h>"] = actions.select_horizontal,
                        ["<C-->"] = actions.select_horizontal,
                        ["<C-\\>"] = actions.select_vertical
                    }
                }
            },
            extensions = {
                fzf = {
                    fuzzy = true,
                    override_generic_sorter = true,
                    override_file_sorter = true,
                    case_mode = "smart_case"
                }
            }
        }

        telescope.load_extension('fzf')

    end
}
return M
