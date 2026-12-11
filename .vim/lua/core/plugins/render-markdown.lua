local M = {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = { "markdown" },
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
        latex = { enabled = false },
        render_modes = { 'n', 'c', 'i' },
        anti_conceal = { enabled = false },

        heading = {
            sign = false,    -- the # marker already marks the heading
            icons = {},      -- keep the raw #, ## ... instead of numbered icons
            width = 'block', -- bar only as wide as the heading text
            right_pad = 1,
            -- the default H1 background links to DiffText, which gruvbox
            -- paints solid yellow; all 6 levels so none fall back to it
            backgrounds = {
                'CursorLine', 'CursorLine', 'CursorLine',
                'CursorLine', 'CursorLine', 'CursorLine',
            },
        },

        -- THE V6.0 FIX: Safely ignore hover windows
        overrides = {
            buftype = {
                nofile = { enabled = false }
            }
        }
    },
}

return M
