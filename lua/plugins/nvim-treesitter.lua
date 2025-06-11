return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main",
    build = ":TSUpdate",
    config = function()
        vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        require("nvim-treesitter").setup({
            ensure_installed = { "help", "javascript", "typescript", "html", "css", "lua" },
            highlight = {
                enable = true,
            },
        })
    end
}
