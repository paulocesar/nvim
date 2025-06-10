return {
    "dense-analysis/ale",
    dependencies = {
        -- airline
        "vim-airline/vim-airline",
        "vim-airline/vim-airline-themes",

        -- languages
        "mxw/vim-jsx",
        "briancollins/vim-jst",
        "pangloss/vim-javascript",
        "isRuslan/vim-es6"
    },
    config = function()
        vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
            desc = "Set HTML and EJS syntax",
            pattern = { "*.html" },
            callback = function(ev)
                vim.o.syntax = "jst"
            end
        })

        vim.b.ale_fixers = { "eslint" }
        vim.g.ale_completion_enabled = 0

        vim.g.airline_theme = "papercolor"
        vim.g["airline#extensions#tabline#enabled"] = 1
        vim.g["airline#extensions#tabline#left_sep"] = " "
        vim.g["airline#extensions#tabline#left_alt_sep"] = "|"
        vim.o.laststatus = 2
    end
}
