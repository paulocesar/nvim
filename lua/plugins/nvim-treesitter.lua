return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main",
    build = ":TSUpdate",
    config = function()
        -- require("nvim-treesitter").install({ "help", "javascript", "typescript", "lua", "css", "html" })
        -- vim.api.nvim_create_autocmd('FileType', {
        --     pattern = { '<filetype>' },
        --     callback = function() vim.treesitter.start() end,
        -- })
    end
}
