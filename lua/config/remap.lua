vim.o.splitbelow = true
vim.o.splitright = true

vim.o.smartindent = true
vim.o.tabstop = 4 
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true 
vim.o.scrolloff = 10 

vim.o.number = true
vim.o.ruler = true

vim.o.incsearch = true
vim.o.showmatch = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.keymap.set("n", "<leader><space>", vim.cmd.nohlsearch);

vim.o.ttyfast = true

vim.o.undofile = true
vim.o.undodir = "~/.tmp//,/tmp//"
vim.o.directory = "~/.tmp//,/tmp//"
vim.o.backupdir = "~/.tmp//,/tmp//"

vim.keymap.set("n", "<leader>e", vim.cmd.Ex);
vim.keymap.set("n", "<leader>l", vim.cmd.bnext);
vim.keymap.set("n", "<leader>h", vim.cmd.bprevious);
vim.keymap.set("n", "<leader>q", ":bp<bar>sp<bar>bn<bar>bd<CR>");
