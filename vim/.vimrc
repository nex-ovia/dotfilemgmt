" =======================================
" == VIM CORE & UX SETTINGS
" =======================================

" Enable syntax highlighting
syntax on

" Enable colorscheme 
" Enable True Color support (16.8 million colors)
set termguicolors

" Force 256 colors for older terminals/Tmux compatibility
set t_Co=256

" Enable file type detection and automatic indentation
filetype plugin indent on

" Set a default colorscheme
colorscheme desert

" Display
set number          " Enable line numbers
set cursorline      " Highlight current line
set showmatch       " Show matching parentheses

" Indentation
set autoindent      " Enable auto-indentation
set tabstop=4       " Set width of a hard tab
set shiftwidth=4    " Set width of an auto-indent
set expandtab       " Convert tabs to spaces

" Interaction
set mouse=a         " Enable mouse support in all modes

" Clipboard (Note: 'unnamedplus' is the correct setting for system clipboard)
set clipboard=unnamedplus

" =======================================
" == CURSOR BLINKING
" =======================================
" Set cursor appearance for different modes.
set guicursor=n-v-c:block-blinkon1
set guicursor+=i:ver25-blinkon1
set guicursor+=r-cr-o:hor20-blinkon1

" =======================================
" == PLUGIN MANAGEMENT (vim-plug)
" =======================================
call plug#begin('~/.vim/plugged')

" File explorer
Plug 'preservim/nerdtree'

" Syntax highlighting for modern languages (Polyglot covers many languages)
Plug 'sheerun/vim-polyglot'

" Auto-completion, Language Server Protocol (LSP) client
Plug 'neoclide/coc.nvim', {'branch': 'release'}

call plug#end()

" =======================================
" == KEYBINDINGS & REMAPS
" =======================================
" Ensure system clipboard (unnamedplus) is used for yank/paste via custom mapping
" NOTE: These keybindings are not strictly necessary if 'set clipboard=unnamedplus' is used.
" nnoremap <C-v> "+p 
" vnoremap <C-c> "+y
