" curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

" SECTION PLUG
    set autoread

    set encoding=utf-8

    set nocompatible
    filetype off

    call plug#begin()
        " plug
        Plug 'junegunn/vim-plug'

        " colorscheme preview
        Plug 'mnishz/colorscheme-preview.vim'

        " languages
        Plug 'mxw/vim-jsx'
        Plug 'briancollins/vim-jst'
        Plug 'pangloss/vim-javascript'
        Plug 'isRuslan/vim-es6'

        " ALE checking
        Plug 'dense-analysis/ale'

        " status bar
        Plug 'vim-airline/vim-airline'
        Plug 'vim-airline/vim-airline-themes'

        " comment lines
        Plug 'tomtom/tcomment_vim'

        " surround symbolds
        Plug 'tpope/vim-surround'

        " tmux
        Plug 'christoomey/vim-tmux-navigator'

        " nerdtree
        Plug 'preservim/nerdtree'

        " find file
        Plug 'ctrlpvim/ctrlp.vim'

    call plug#end()

    delc PlugUpgrade

    syntax enable
    filetype plugin indent on

    " change mapleader to <space>
    let mapleader=" "

    " change between buffers with <number><leader>b
    nnoremap <expr> <Leader>b ":<C-u>b" . (v:count ? v:count : "#") . "<CR>"

    " change to the next and previous buffers
    map <Leader>l :bnext<CR>
    map <Leader>h :bprevious<CR>

    " close a buffer and keep current tab
    map <leader>q :bp<bar>sp<bar>bn<bar>bd<CR>

    command! BufCurOnly execute '%bdelete|edit#|bdelete#'
    map <leader>c :BufCurOnly<CR>

    " navigate in quick fix files
    map <leader>i :cn<CR>zv
    map <leader>o :cp<CR>zv

    " refresh highlight
    map <leader>s :syntax sync fromstart<CR>

" SECTION VIM BASIC CONFIGS
    " make backspace delete any character
    set backspace=indent,eol,start

    " buffer opening orientation
    set splitbelow
    set splitright

    " tab and indentation
    set smartindent
    set tabstop=4
    set shiftwidth=4
    set softtabstop=4
    set expandtab

    " minimal number of screen lines to keep above and below the cursor.
    set scrolloff=10

    " line numbers
    set number
    set ruler

    " search and highlight
    set incsearch
    set showmatch
    set hlsearch
    set ignorecase
    set smartcase
    nnoremap <leader><space> :nohlsearch<CR>

    " tty
    set ttyfast

    " context files
    set undofile
    set directory=~/.tmp//,/tmp//
    set undodir=~/.tmp//,/tmp//
    set backupdir=~/.tmp//,/tmp//

" SECTION COLORS
    colo desert

    " set overlength colors
    highlight ColorColumn ctermbg=gray ctermfg=red
    set colorcolumn=81

    " set suggestion dropdown colors
    highlight Search term=reverse ctermfg=white
    highlight Visual term=reverse ctermfg=white
    highlight Pmenu ctermbg=black ctermfg=white gui=bold
    highlight PmenuSel ctermbg=white ctermfg=black

" SECTION CLEAN WHITESPACE
    autocmd BufWritePre * :%s/\s\+$//e

" SECTION HTML AND EJS
    au FileType xml setlocal equalprg=xmllint\ --format\ --recover\ -\ 2>/dev/null
    autocmd BufNewFile,BufRead *.html set syntax=jst

" SECTION ASRLINE
    let g:airline_theme = 'papercolor'
    let g:airline#extensions#tabline#enabled = 1
    let g:airline#extensions#tabline#left_sep = ' '
    let g:airline#extensions#tabline#left_alt_sep = '|'
    set laststatus=2

" SECTION ALE
    let b:ale_fixers = ['eslint']
    let g:ale_completion_enabled = 0

    " find source references
    nnoremap <leader>d :ALEGoToImplementation<CR>
    nnoremap <leader>r :ALEFindReferences<CR>
    nnoremap <leader>i :ALEGoToDefinition<CR>

    " navigate between errors
    nnoremap <leader>k <Plug>(ale_previous_wrap)
    nnoremap <leader>j <Plug>(ale_next_wrap)

" SECTION SURROUND
    map <leader>' cs'"

" SECTION NERDTREE
    nnoremap <C-t> :NERDTreeToggle<CR>

    " open when starts with a directory argument.
    autocmd StdinReadPre * let s:std_in=1
    autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists('s:std_in') |
        \ execute 'NERDTree' argv()[0] | wincmd p | enew | execute 'cd '.argv()[0] | endif

    " exit is the only window remaining in the only tab.
    autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" SECTION CTRLP
    let g:ctrlp_custom_ignore = 'node_modules\|DS_Store\|.git'
