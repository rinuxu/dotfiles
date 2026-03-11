-- Keymapping configuration
local wk = require "which-key"
local autocmd = vim.api.nvim_create_autocmd

-- FILETYPE-DEPENDENT GROUPS (hybrid approach)
-- Groups use modern cond for dynamic visibility, individual mappings use autocmds

-- LaTeX group (dynamic group header)
wk.add {
  {
    "<leader>l",
    group = function()
      local ft = vim.bo.filetype
      return vim.tbl_contains({ "tex", "latex", "bib", "cls", "sty" }, ft) and "latex" or nil
    end,
    icon = "󰙩",
    cond = function()
      return vim.tbl_contains({ "tex", "latex", "bib", "cls", "sty" }, vim.bo.filetype)
    end,
  },
}

wk.add {
  { "<leader>e", "<cmd> NvimTreeToggle<CR>", desc = "open explorer", icon = "󰙅 " },
}

-- LaTeX individual mappings (autocmd approach)
autocmd("FileType", {
  pattern = { "tex", "latex", "bib", "cls", "sty" },
  callback = function()
    wk.add {
      { "<leader>la", "<cmd>lua PdfAnnots()<CR>", desc = "annotate", icon = "󰏪", buffer = 0 },
      {
        "<leader>lb",
        "<cmd>terminal bibexport -o %:p:r.bib %:p:r.aux<CR>",
        desc = "bib export",
        icon = "󰈝",
        buffer = 0,
      },
      { "<leader>lc", "<cmd>VimtexCompile<CR>", desc = "compile", icon = "󰖷", buffer = 0 },
      { "<leader>le", "<cmd>VimtexErrors<CR>", desc = "errors", icon = "󰅚", buffer = 0 },
      { "<leader>lf", "<cmd>terminal latexindent -w %:p:r.tex<CR>", desc = "format", icon = "󰉣", buffer = 0 },
      {
        "<leader>lg",
        "<cmd>e ~/.config/nvim/templates/Glossary.tex<CR>",
        desc = "glossary",
        icon = "󰈚",
        buffer = 0,
      },
      { "<leader>li", "<cmd>VimtexTocOpen<CR>", desc = "index", icon = "󰋽", buffer = 0 },
      { "<leader>lk", "<cmd>VimtexClean<CR>", desc = "kill aux", icon = "󰩺", buffer = 0 },
      { "<leader>lm", "<plug>(vimtex-context-menu)", desc = "menu", icon = "󰍉", buffer = 0 },
      { "<leader>lv", "<cmd>VimtexView<CR>", desc = "view", icon = "󰛓", buffer = 0 },
      { "<leader>lw", "<cmd>VimtexCountWords!<CR>", desc = "word count", icon = "󰆿", buffer = 0 },
      { "<leader>lx", "<cmd>:VimtexClearCache All<CR>", desc = "clear cache", icon = "󰃢", buffer = 0 },
    }
  end,
})

-- ACTIONS group (global actions only)
wk.add {
  { "<leader>a", group = "actions", icon = "󰌵" },
  { "<leader>ao", "za", desc = "toggle fold under cursor", icon = "󰘖" },
  { "<leader>aT", "<cmd>lua ToggleFoldingMethod()<CR>", desc = "toggle folding method", icon = "󰘖" },
  { "<leader>aU", "<cmd>lua OpenUrlUnderCursor()<CR>", desc = "open URL under cursor", icon = "󰖟" },
}

-- Filetype-specific actions (autocmd approach)
-- Python actions (only for .py files) - This fixes the model checker issue!
autocmd("FileType", {
  pattern = { "python" },
  callback = function()
    wk.add {
      { "<leader>ap", "<cmd>TermExec cmd='python %:p:r.py'<CR>", desc = "python", icon = "󰌠", buffer = 0 },
    }
  end,
})

-- Pandoc group (dynamic group header)
wk.add {
  {
    "<leader>p",
    group = function()
      return vim.tbl_contains({ "markdown", "md", "tex", "latex", "org", "rst", "html", "docx" }, vim.bo.filetype)
          and "pandoc"
        or nil
    end,
    icon = "󰈙",
    cond = function()
      return vim.tbl_contains({ "markdown", "md", "tex", "latex", "org", "rst", "html", "docx" }, vim.bo.filetype)
    end,
  },
}

-- Pandoc individual mappings (autocmd approach)
autocmd("FileType", {
  pattern = { "markdown", "md", "tex", "latex", "org", "rst", "html", "docx" },
  callback = function()
    wk.add {
      { "<leader>pw", "<cmd>TermExec cmd='pandoc %:p -o %:p:r.docx'<CR>", desc = "word", icon = "󰈭", buffer = 0 },
      { "<leader>pm", "<cmd>TermExec cmd='pandoc %:p -o %:p:r.md'<CR>", desc = "markdown", icon = "󱀈", buffer = 0 },
      { "<leader>ph", "<cmd>TermExec cmd='pandoc %:p -o %:p:r.html'<CR>", desc = "html", icon = "󰌝", buffer = 0 },
      { "<leader>pl", "<cmd>TermExec cmd='pandoc %:p -o %:p:r.tex'<CR>", desc = "latex", icon = "󰐺", buffer = 0 },
      {
        "<leader>pp",
        "<cmd>TermExec cmd='pandoc %:p -o %:p:r.pdf' open=0<CR>",
        desc = "pdf",
        icon = "󰈙",
        buffer = 0,
      },
      { "<leader>pv", "<cmd>TermExec cmd='sioyek %:p:r.pdf &' open=0<CR>", desc = "view", icon = "󰛓", buffer = 0 },
    }
  end,
})

-- FIND group
wk.add {
  { "<leader>f", group = "find", icon = "󰍉" },
  { "<leader>fc", "<cmd>Telescope bibtex format_string=\\citet{%s}<CR>", desc = "citations", icon = "󰈙" },
  { "<leader>fl", "<cmd>Telescope resume<CR>", desc = "last search", icon = "󰺄" },
  {
    "<leader>fp",
    "<cmd>lua require('neotex.util.misc').copy_buffer_path()<CR>",
    desc = "copy buffer path",
    icon = "󰆏",
  },
  { "<leader>fq", "<cmd>Telescope quickfix<CR>", desc = "quickfix", icon = "󰁨" },
  { "<leader>fg", "<cmd>Telescope git_commits<CR>", desc = "git history", icon = "󰊢" },
  { "<leader>fk", "<cmd>Telescope keymaps<CR>", desc = "keymaps", icon = "󰌌" },
  { "<leader>fr", "<cmd>Telescope registers<CR>", desc = "registers", icon = "󰊄" },
  { "<leader>fs", "<cmd>Telescope grep_string<CR>", desc = "string", icon = "󰊄" },
}
-- RUN group
wk.add {
  { "<leader>r", group = "run", icon = "󰐊" },
  { "<leader>rc", "<cmd>TermExec cmd='rm -rf ~/.cache/nvim' open=0<CR>", desc = "clear plugin cache", icon = "󰃢" },
  {
    "<leader>rk",
    "<cmd>TermExec cmd='rm -rf ~/.local/share/nvim/lazy && rm -f ~/.config/nvim/lazy-lock.json' open=0<CR>",
    desc = "wipe plugins and lock file",
    icon = "󰩺",
  },
  {
    "<leader>rn",
    "function() vim.diagnostic.goto_next{popup_opts = {show_header = false}} end",
    desc = "next",
    icon = "󰮰",
  },
  {
    "<leader>rp",
    "function() vim.diagnostic.goto_prev{popup_opts = {show_header = false}} end",
    desc = "prev",
    icon = "󰮲",
  },
  { "<leader>rr", "<cmd>ReloadConfig<cr>", desc = "reload configs", icon = "󰜉" },
  { "<leader>rm", "<cmd>lua Snacks.notifier.show_history()<cr>", desc = "show messages", icon = "󰍡" },
}

-- LaTeX Templates group (dynamic group header)
wk.add {
  {
    "<leader>T",
    group = function()
      return vim.tbl_contains({ "tex", "latex" }, vim.bo.filetype) and "templates" or nil
    end,
    icon = "󰈭",
    cond = function()
      return vim.tbl_contains({ "tex", "latex" }, vim.bo.filetype)
    end,
  },
}

-- LaTeX Templates individual mappings (autocmd approach)
autocmd("FileType", {
  pattern = { "tex", "latex" },
  callback = function()
    wk.add {
      {
        "<leader>Ta",
        "<cmd>read ~/.config/nvim/templates/article.tex<CR>",
        desc = "article.tex",
        icon = "󰈙",
        buffer = 0,
      },
      {
        "<leader>Tb",
        "<cmd>read ~/.config/nvim/templates/beamer_slides.tex<CR>",
        desc = "beamer_slides.tex",
        icon = "󰈙",
        buffer = 0,
      },
      {
        "<leader>Tg",
        "<cmd>read ~/.config/nvim/templates/glossary.tex<CR>",
        desc = "glossary.tex",
        icon = "󰈙",
        buffer = 0,
      },
      {
        "<leader>Th",
        "<cmd>read ~/.config/nvim/templates/handout.tex<CR>",
        desc = "handout.tex",
        icon = "󰈙",
        buffer = 0,
      },
      {
        "<leader>Tl",
        "<cmd>read ~/.config/nvim/templates/letter.tex<CR>",
        desc = "letter.tex",
        icon = "󰈙",
        buffer = 0,
      },
      {
        "<leader>Tm",
        "<cmd>read ~/.config/nvim/templates/MultipleAnswer.tex<CR>",
        desc = "MultipleAnswer.tex",
        icon = "󰈙",
        buffer = 0,
      },
      {
        "<leader>Tr",
        function()
          local template_dir = vim.fn.expand "~/.config/nvim/templates/report"
          local current_dir = vim.fn.getcwd()
          vim.fn.system("cp -r " .. vim.fn.shellescape(template_dir) .. " " .. vim.fn.shellescape(current_dir))
          vim.notify("Copied report/ directory to " .. current_dir)
        end,
        desc = "Copy report/ directory",
        icon = "󰉖",
        buffer = 0,
      },
      {
        "<leader>Ts",
        function()
          local template_dir = vim.fn.expand "~/.config/nvim/templates/springer"
          local current_dir = vim.fn.getcwd()
          vim.fn.system("cp -r " .. vim.fn.shellescape(template_dir) .. " " .. vim.fn.shellescape(current_dir))
          vim.notify("Copied springer/ directory to " .. current_dir)
        end,
        desc = "Copy springer/ directory",
        icon = "󰉖",
        buffer = 0,
      },
    }
  end,
})

wk.add {
  { "<leader>cc", "1z=", desc = "Correct spelling", icon = "󰓆 " },
  { "<leader>q", ":qa<CR>", desc = "Quit all windows", icon = " " },
  { "<leader>tt", ":lua require('base46').toggle_transparency()<CR>", desc = "Toggle transparency"},
}
