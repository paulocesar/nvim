-- encoding
vim.o.encoding = "utf-8"

-- split display
vim.o.splitbelow = true
vim.o.splitright = true

-- mouse
vim.o.mouse = ""

-- tab and indentation
vim.o.smartindent = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.backspace = "indent,eol,start"

-- minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- display numbers and ruler
vim.o.number = true
vim.o.ruler = true

-- search
vim.o.incsearch = true
vim.o.showmatch = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.keymap.set("n", "<leader><space>", vim.cmd.nohlsearch);

-- tty
vim.o.ttyfast = true

-- context files
vim.o.undofile = true
vim.o.undodir = "~/.tmp//,/tmp//"
vim.o.directory = "~/.tmp//,/tmp//"
vim.o.backupdir = "~/.tmp//,/tmp//"

-- remap
vim.keymap.set("n", "<leader>e", vim.cmd.Ex);
vim.keymap.set("n", "<leader>l", vim.cmd.bnext);
vim.keymap.set("n", "<leader>h", vim.cmd.bprevious);
vim.keymap.set("n", "<leader>q", ":bp<bar>sp<bar>bn<bar>bd<CR>");
vim.keymap.set("n", "<leader>s", ":syntax sync fromstart<CR>");
vim.keymap.set('n', "<leader>'", "<Plug>Csurround\"'")
vim.keymap.set('n', "<leader>\"", "<Plug>Csurround'\"")

-- clear withspaces on save
vim.api.nvim_create_autocmd("FileType", {
    desc = "Clear whitespaces",
    callback = function()
        vim.api.nvim_create_autocmd("BufWritePre", {
            pattern = "<buffer>",
            callback = function()
                local curpos = vim.api.nvim_win_get_cursor(0)
                vim.cmd([[keeppatterns %s/\s\+$//e]])
                vim.api.nvim_win_set_cursor(0, curpos)
            end,
        })
    end,
})
