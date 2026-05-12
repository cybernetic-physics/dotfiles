" Neovim config - Source main vimrc
source ~/.vimrc

" Neovim-specific settings
if has('nvim')
    " Better terminal colors
    set termguicolors

    " Use system clipboard
    set clipboard+=unnamedplus

    " Terminal mode mappings
    tnoremap <Esc> <C-\><C-n>
    tnoremap <C-h> <C-\><C-n><C-w>h
    tnoremap <C-j> <C-\><C-n><C-w>j
    tnoremap <C-k> <C-\><C-n><C-w>k
    tnoremap <C-l> <C-\><C-n><C-w>l

    " Open terminal
    nnoremap <leader>tt :split term://zsh<CR>
    nnoremap <leader>tv :vsplit term://zsh<CR>
endif
