require "nvchad.autocmds"
local autocmd = vim.api.nvim_create_autocmd

-- Compile dwm on config change
autocmd("BufWritePost", {
  pattern = "config.h",
  command = "!cd ~/.config/dwm/ && sudo make install clean"
})

autocmd("FileType", {
  pattern = "tex",
  callback = function()
    vim.opt_local.wrapmargin = 10
    vim.opt_local.formatoptions:append("t")
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
    vim.opt_local.wrap = true
  end,
})

-- Exit snippet when returning to normal mode
local function leave_snippet()
    if
        ((vim.v.event.old_mode == 's' and vim.v.event.new_mode == 'n') or vim.v.event.old_mode == 'i')
        and require('luasnip').session.current_nodes[vim.api.nvim_get_current_buf()]
        and not require('luasnip').session.jump_active
    then
        require('luasnip').unlink_current()
    end
end
autocmd("ModeChanged", {callback=leave_snippet})
