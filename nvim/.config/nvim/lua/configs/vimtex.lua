-- VimTeX configuration goes here, e.g.
vim.g.vimtex_view_method = "zathura"
-- Suppression settings
vim.g.vimtex_quickfix_mode = 0 -- Suppress quickfix on save/build
vim.g.vimtex_log_ignore = { -- Suppress specific log messages
    "Underfull",
    "Overfull",
    "specifier changed to",
    "Token not allowed in a PDF string",
}
