local lint = require("lint")

lint.linters_by_ft = {
    python = { "ruff" },
    c = { "clangtidy" },
    cpp = { "clangtidy" },
    sh = {"shellcheck"}
}

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
    callback = function()
        lint.try_lint()
    end,
})
