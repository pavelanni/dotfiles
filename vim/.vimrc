" Basic Vim configuration

" Enable syntax highlighting
syntax on

" Show line numbers
set number

" Show relative line numbers
set relativenumber

" Enable mouse support
set mouse=a

" Set tab width
set tabstop=4
set shiftwidth=4
set expandtab

" Enable auto-indent
set autoindent
set smartindent

" Show matching brackets
set showmatch

" Enable search highlighting
set hlsearch
set incsearch

" Ignore case in search unless uppercase is used
set ignorecase
set smartcase

" Show command in bottom bar
set showcmd

" Enable line wrapping
set wrap
set linebreak

" Enable file type detection
filetype plugin indent on

" Set encoding
set encoding=utf-8

" Keep cursor centered
set scrolloff=8

" Enable backspace over everything
set backspace=indent,eol,start

" Save undo history
set undofile
set undodir=~/.vim/undodir

" Disable swap files
set noswapfile
set nobackup

" Color scheme (if available)
" colorscheme desert

" Status line
set laststatus=2
set statusline=%F\ %m%r%h%w\ [%{&ff}]\ %y\ [%p%%]\ [%l,%c]

" Key mappings
" Leader key
let mapleader = ","

" Clear search highlighting
nnoremap <leader><space> :nohlsearch<CR>

" Quick save
nnoremap <leader>w :w<CR>

" Quick quit
nnoremap <leader>q :q<CR>

" Navigate splits
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
