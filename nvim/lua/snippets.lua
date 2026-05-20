local ls = require("luasnip")
local s = ls.s
local t = ls.t
local f = ls.f
local i = ls.i

local function get_header_guard()
  -- Get filename, uppercase it, and replace dots/slashes with underscores
  return vim.fn.expand("%:t"):upper():gsub("[%./]", "_")
end

ls.add_snippets("cpp", {
  s("guard", {
    -- #ifndef
    f(function() return "#ifndef _" .. get_header_guard() end),
    -- #define
    f(function() return {"", "#define _" .. get_header_guard(), "", ""} end),

    i(0), -- Cursor position

    -- #endif
    f(function() return {"", "", "#endif // !_" .. get_header_guard()} end),
  }),
})

-- Apply to C as well
ls.add_snippets("c", ls.get_snippets("cpp"))
