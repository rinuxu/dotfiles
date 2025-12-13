local presence = require "presence"

local function editing(filename)
    -- Match the last dot and capture everything after it
    local ext = filename:match("^.+(%..+)$")
    if ext then
        return "Editing a " .. ext:sub(2) .. " file." -- remove the leading dot
    else
        return nil -- no extension found
    end
end

presence.setup {
    -- General options
    neovim_image_text   = "The One True Text Editor", -- Text displayed when hovered over the Neovim image
    main_image          = "file",                   -- Main image display (either "neovim" or "file")
    enable_line_number  = false,                      -- Displays the current line number instead of the current project
    blacklist           = {},                         -- A list of strings or Lua patterns that disable Rich Presence if the current file name, path, or workspace matches
    show_time           = false,                       -- Show the timer

    -- Rich Presence text options
    editing_text        = editing,               -- Format string rendered when an editable file is loaded in the buffer (either string or function(filename: string): string)
    file_explorer_text  = "",              -- Format string rendered when browsing a file explorer (either string or function(file_explorer_name: string): string)
    git_commit_text     = "Committing changes",       -- Format string rendered when committing changes in git (either string or function(filename: string): string)
    plugin_manager_text = "Managing plugins",         -- Format string rendered when managing plugins (either string or function(plugin_manager_name: string): string)
    reading_text        = "",               -- Format string rendered when a read-only or unmodifiable file is loaded in the buffer (either string or function(filename: string): string)
    workspace_text      = "Working on %s",            -- Format string rendered when in a git repository (either string or function(project_name: string|nil, filename: string): string)
    line_number_text    = "",        -- Format string rendered when `enable_line_number` is set to true (either string or function(line_number: number, line_count: number): string)
}
