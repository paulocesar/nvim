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
        "isRuslan/vim-es6",
        "fatih/vim-go"
    },
    config = function()
        -- ALE
        vim.b.ale_fixers = { "eslint" }
        vim.g.ale_completion_enabled = 0

        vim.keymap.set("n", "<leader>k", "<Plug>(ale_previous_wrap)");
        vim.keymap.set("n", "<leader>j", "<Plug>(ale_next_wrap)");

        -- AIR LINE
        vim.g.airline_theme = "papercolor"
        vim.g["airline#extensions#tabline#enabled"] = 1
        vim.g["airline#extensions#tabline#left_sep"] = " "
        vim.g["airline#extensions#tabline#left_alt_sep"] = "|"
        vim.o.laststatus = 2

        -- HTML AND EJS SYNTAX
        vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
            desc = "Set HTML and EJS syntax",
            pattern = { "*.html" },
            callback = function(ev)
                vim.o.syntax = "jst"
            end
        })

    end
}
