-- neotex.plugins.editor.which-key
-- Keymapping configuration

--[[ WHICH-KEY MAPPINGS - COMPLETE REFERENCE
-----------------------------------------------------------

This module configures which-key.nvim using the modern v3 API with proper icon 
support and logical grouping by application domain. All LaTeX commands are 
consolidated under <leader>l, LSP commands moved to <leader>i, and TODO commands 
use <leader>t with TEMPLATES under <leader>T.

----------------------------------------------------------------------------------
TOP-LEVEL MAPPINGS (<leader>)                   | DESCRIPTION
----------------------------------------------------------------------------------
<leader>c - Create vertical split               | Split window vertically
<leader>d - Save and delete buffer              | Save file and close buffer
<leader>e - Toggle NvimTree explorer            | Open/close file explorer
<leader>k - Maximize split                      | Make current window full screen
<leader>q - Save all and quit                   | Save all files and exit Neovim
<leader>u - Open Telescope undo                 | Show undo history with preview
<leader>w - Write all files                     | Save all open files

----------------------------------------------------------------------------------
ACTIONS (<leader>a)                             | DESCRIPTION
----------------------------------------------------------------------------------
<leader>af - Format buffer                      | Format current buffer via LSP
<leader>ah - Toggle local highlight             | Highlight current word occurrences
<leader>al - Toggle Lean info view              | Show/hide Lean information panel
<leader>am - Run model checker                  | Execute model checker on file
<leader>ap - Run Python file                    | Execute current Python file
<leader>ar - Recalculate autolist               | Fix numbering in lists
<leader>au - Update CWD                         | Change to file's directory
<leader>as - Edit snippets                      | Open snippets directory
<leader>aS - SSH connect                        | Connect to MIT server via SSH
<leader>aU - Open URL                           | Open URL under cursor
<leader>aF - Toggle all folds                   | Toggle all folds open/closed
<leader>ao - Toggle fold                        | Toggle fold under cursor
<leader>aT - Toggle folding method              | Switch between manual/smart folding

----------------------------------------------------------------------------------
FIND (<leader>f)                                | DESCRIPTION
----------------------------------------------------------------------------------
<leader>fa - Find all files                     | Search all files, including hidden
<leader>fb - Find buffers                       | Switch between open buffers
<leader>fc - Find citations                     | Search BibTeX citations
<leader>ff - Find in project                    | Search text in project files
<leader>fl - Resume last search                 | Continue previous search
<leader>fp - Copy buffer path                   | Copy current file path to clipboard
<leader>fq - Find in quickfix                   | Search within quickfix list
<leader>fg - Git commit history                 | Browse git commit history
<leader>fh - Help tags                          | Search Neovim help documentation
<leader>fk - Keymaps                            | Show all keybindings
<leader>fr - Registers                          | Show clipboard registers
<leader>fs - Search string                      | Search for string in project
<leader>fw - Search word under cursor           | Find current word in project
<leader>fy - Yank history                       | Browse clipboard history

----------------------------------------------------------------------------------
GIT (<leader>g)                                 | DESCRIPTION
----------------------------------------------------------------------------------
<leader>gb - Checkout branch                    | Switch to another git branch
<leader>gc - View commits                       | Show commit history
<leader>gd - View diff                          | Show changes against HEAD
<leader>gg - Open lazygit                       | Launch terminal git interface
<leader>gj - Next hunk                          | Jump to next change
<leader>gk - Previous hunk                      | Jump to previous change
<leader>gl - Line blame                         | Show git blame for current line
<leader>gp - Preview hunk                       | Preview current change
<leader>gs - Git status                         | Show files with changes
<leader>gt - Toggle blame                       | Toggle line blame display

----------------------------------------------------------------------------------
AI HELP (<leader>h)                             | DESCRIPTION
----------------------------------------------------------------------------------
<leader>ha - Ask                                | Ask Avante AI a question
<leader>hc - Chat                               | Start chat with Avante AI
<leader>ht - Toggle Avante                      | Show/hide Avante interface
<leader>hs - Selected edit                      | Edit selected text with AI
<leader>ho - Open Claude Code                   | Toggle Claude Code terminal
<leader>hb - Add buffer to Claude               | Add current file to Claude context
<leader>hr - Add directory to Claude            | Add current directory to Claude context
<leader>hx - Open MCP Hub                       | Access MCP Hub interface
<leader>hd - Set model & provider               | Change AI model with defaults
<leader>he - Edit prompts                       | Open system prompt manager
<leader>hi - Interrupt                          | Stop AI generation
<leader>hk - Clear                              | Clear Avante chat/content
<leader>hm - Select model                       | Choose AI model for current provider
<leader>hp - Select prompt                      | Choose system prompt
<leader>hf - Refresh                            | Reload AI assistant

----------------------------------------------------------------------------------
LSP & LINT (<leader>i)                          | DESCRIPTION
----------------------------------------------------------------------------------
<leader>ib - Buffer diagnostics                 | Show all errors in current file
<leader>ic - Code action                        | Show available code actions
<leader>id - Go to definition                   | Jump to symbol definition
<leader>iD - Go to declaration                  | Jump to symbol declaration
<leader>ih - Hover help                         | Show documentation under cursor
<leader>ii - Implementations                    | Find implementations of symbol
<leader>il - Line diagnostics                   | Show errors for current line
<leader>in - Next diagnostic                    | Go to next error/warning
<leader>ip - Previous diagnostic                | Go to previous error/warning
<leader>ir - References                         | Find all references to symbol
<leader>is - Restart LSP                        | Restart language server
<leader>it - Toggle LSP                         | Start/stop language server
<leader>iy - Copy diagnostics                   | Copy diagnostics to clipboard
<leader>iR - Rename                             | Rename symbol under cursor
<leader>iL - Lint file                          | Run linters on current file
<leader>ig - Toggle global linting              | Enable/disable linting globally
<leader>iB - Toggle buffer linting              | Enable/disable linting for buffer

----------------------------------------------------------------------------------
JUPYTER (<leader>j)                             | DESCRIPTION
----------------------------------------------------------------------------------
<leader>je - Execute cell                       | Run current notebook cell
<leader>jj - Next cell                          | Navigate to next cell
<leader>jk - Previous cell                      | Navigate to previous cell
<leader>jn - Execute and next                   | Run cell and move to next
<leader>jo - Insert cell below                  | Add new cell below current
<leader>jO - Insert cell above                  | Add new cell above current
<leader>js - Split cell                         | Split current cell at cursor
<leader>jc - Comment cell                       | Comment out current cell
<leader>ja - Run all cells                      | Execute all notebook cells
<leader>jb - Run cells below                    | Run notebook cells below cursor
<leader>ju - Merge with cell above              | Join current cell with cell above
<leader>jd - Merge with cell below              | Join current cell with cell below
<leader>ji - Start IPython REPL                 | Start Python interactive shell
<leader>jt - Send motion to REPL                | Send text via motion to REPL
<leader>jl - Send line to REPL                  | Send current line to REPL
<leader>jf - Send file to REPL                  | Send entire file to REPL
<leader>jq - Exit REPL                          | Close the REPL
<leader>jr - Clear REPL                         | Clear the REPL screen
<leader>jv - Send visual selection to REPL      | Send selected text to REPL

----------------------------------------------------------------------------------
LATEX (<leader>l)                               | DESCRIPTION
----------------------------------------------------------------------------------
<leader>la - PDF annotations                    | Work with PDF annotations
<leader>lb - Export bibliography                | Export BibTeX to separate file
<leader>lc - Compile LaTeX document             | Build/compile current document
<leader>le - Show VimTeX errors                 | Display LaTeX error messages
<leader>lf - Format tex file                    | Format LaTeX using latexindent
<leader>lg - Edit glossary                      | Open LaTeX glossary template
<leader>li - Open LaTeX table of contents       | Show document structure
<leader>lk - Clean VimTeX aux files             | Remove LaTeX auxiliary files
<leader>lm - VimTeX context menu                | Show VimTeX context actions
<leader>lv - View compiled LaTeX document       | Preview PDF output
<leader>lw - Count words                        | Count words in LaTeX document
<leader>lx - Clear VimTeX cache                 | Clear LaTeX compilation cache

----------------------------------------------------------------------------------
MARKDOWN (<leader>m)                            | DESCRIPTION
----------------------------------------------------------------------------------
<leader>ml - Run Lectic                         | Run Lectic on current file
<leader>mn - New Lectic file                    | Create new Lectic file with template
<leader>ms - Submit selection                   | Submit visual selection with user message
<leader>mp - Format buffer                      | Format code with conform.nvim
<leader>mu - Open URL                           | Open URL under cursor
<leader>ma - Toggle all folds                   | Toggle all folds open/closed
<leader>mf - Toggle fold                        | Toggle fold under cursor
<leader>mt - Toggle folding method              | Switch between manual/smart folding

----------------------------------------------------------------------------------
NIXOS (<leader>n)                               | DESCRIPTION
----------------------------------------------------------------------------------
<leader>nd - Nix develop                        | Enter nix development shell
<leader>nf - Rebuild flake                      | Rebuild system from flake
<leader>ng - Garbage collection                 | Clean up old nix packages (15d)
<leader>np - Browse packages                    | Open nixOS packages website
<leader>nm - MyNixOS                            | Open MyNixOS website
<leader>nh - Home-manager switch                | Apply home-manager changes
<leader>nr - Rebuild nix                        | Run update.sh script
<leader>nu - Update flake                       | Update flake dependencies

----------------------------------------------------------------------------------
PANDOC (<leader>p)                              | DESCRIPTION
----------------------------------------------------------------------------------
<leader>pw - Convert to Word                    | Convert to .docx format
<leader>pm - Convert to Markdown                | Convert to .md format
<leader>ph - Convert to HTML                    | Convert to .html format
<leader>pl - Convert to LaTeX                   | Convert to .tex format
<leader>pp - Convert to PDF                     | Convert to .pdf format
<leader>pv - View PDF                           | Open PDF in document viewer

----------------------------------------------------------------------------------
RUN (<leader>r)                                 | DESCRIPTION
----------------------------------------------------------------------------------
Find all TODOs in project
<leader>tn - Next todo                          | Jump to next TODO comment
<leader>tp - Previous todo                      | Jump to previous TODO comment
<leader>tl - Todo location list                 | Show TODOs in location list
<leader>tq - Todo quickfix                      | Show TODOs in quickfix list

----------------------------------------------------------------------------------
TEMPLATES (<leader>T)                           | DESCRIPTION
----------------------------------------------------------------------------------
<leader>Ta - Article.tex                        | Insert article template
<leader>Tb - Beamer_slides.tex                  | Insert beamer presentation template
<leader>Tg - Glossary.tex                       | Insert glossary template
<leader>Th - Handout.tex                        | Insert handout template
<leader>Tl - Letter.tex                         | Insert letter template
<leader>Tm - MultipleAnswer.tex                 | Insert multiple answer template
<leader>Tr - Copy report/ directory             | Copy report template directory
<leader>Ts - Copy springer/ directory           | Copy springer template directory

----------------------------------------------------------------------------------
TEXT (<leader>x)                                | DESCRIPTION
----------------------------------------------------------------------------------
<leader>xa - Align                              | Start text alignment
<leader>xA - Align with preview                 | Start alignment with preview
<leader>xs - Split/join toggle                  | Toggle between single/multi-line
<leader>xd - Toggle diff overlay                | Show diff between buffer and clipboard
<leader>xw - Toggle word diff                   | Show word-level diffs

----------------------------------------------------------------------------------
YANK (<leader>y)                                | DESCRIPTION
----------------------------------------------------------------------------------
<leader>yh - Yank history                       | Browse clipboard history with Telescope
<leader>yc - Clear history                      | Clear the yank history

----------------------------------------------------------------------------------
VISUAL MODE MAPPINGS                            | DESCRIPTION
----------------------------------------------------------------------------------
<leader>ss - Add surrounding to selection       | Surround selected text (visual mode)
]]

local wk = require "which-key"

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

-- LaTeX individual mappings (autocmd approach)
vim.api.nvim_create_autocmd("FileType", {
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
}

-- Filetype-specific actions (autocmd approach)
-- Python actions (only for .py files) - This fixes the model checker issue!
vim.api.nvim_create_autocmd("FileType", {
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
vim.api.nvim_create_autocmd("FileType", {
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
    "<leader>re",
    "<cmd>lua require('neotex.util.diagnostics').show_all_errors()<CR>",
    desc = "show linter errors",
    icon = "󰅚",
  },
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
vim.api.nvim_create_autocmd("FileType", {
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
