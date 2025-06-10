return {
    "rose-pine/neovim",
    name = "rose-pine",
    config = function()
        -- theme
        color = color or "rose-pine-dawn"
        vim.cmd.colorscheme("rose-pine-dawn")

        -- column limit line
        vim.opt.colorcolumn = "81"
        vim.api.nvim_set_hl(0, "ColorColumn", {
            ctermbg="gray",
            bg="white",
            ctermfg="white"
        })
    end
}
