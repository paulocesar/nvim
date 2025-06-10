return {
    "rose-pine/neovim",
    name = "rose-pine",
    config = function()
        color = color or "rose-pine-dawn"
        vim.cmd.colorscheme("rose-pine-dawn")
    end
}
