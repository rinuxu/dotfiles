local ls = require("luasnip")
local s = ls.s
local t = ls.t
local f = ls.f
local i = ls.i

-- Function to get the filename and format it (e.g., mmio.h -> MMIO_H)
local function get_header_guard()
  local filename = vim.fn.expand("%:t"):upper():gsub("[%./]", "_")
  return filename
end

ls.add_snippets("cpp", {
  s("guard", {
    f(function() return "#ifndef _" .. get_header_guard() end),
    t({"", "#define _" .. get_header_guard(), "", ""}),
    i(0), -- This is where your cursor will land
    t({"", "", "#endif // !_" .. get_header_guard()}),
  }),
})

-- Copy for C files as well
ls.add_snippets("c", ls.get_snippets("cpp"))
