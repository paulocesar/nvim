return {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local builtin = require("telescope.builtin")

        vim.keymap.set("n", "<leader>r", function()
            builtin.resume({ previewer = false })
        end)

        vim.keymap.set("n", "<C-p>", function()
            builtin.git_files({ previewer = false })
        end)

        vim.keymap.set("n", "<leader>f", function()
            builtin.find_files({ previewer = false })
        end)

        vim.keymap.set("n", "<leader>g", function()
            builtin.grep_string({
                search = vim.fn.input("grep> "),
                previewer = false
            });
        end)
    end
}
