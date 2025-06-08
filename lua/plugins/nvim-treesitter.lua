return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main",
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup({
            ensure_installed = { "help", "javascript", "typescript", "html", "css", "lua" },
            highlight = {
                enable = true,
            },
        })
    end
}
