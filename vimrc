set nocompatible
set background=dark
set termguicolors
filetype plugin indent on
syntax enable

" vimrc ファイルのディレクトリを取得
let s:vimrc_dir = fnamemodify(expand('$MYVIMRC'), ':h')

if filereadable(s:vimrc_dir . '/_plugins.vim')
  if empty(glob(s:vimrc_dir . '/autoload/plug.vim'))
    silent execute '!curl -fLo ' . s:vimrc_dir . '/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
  endif
  execute 'source ' . s:vimrc_dir . '/_plugins.vim'
endif

if filereadable(s:vimrc_dir . '/_general.vim')
  execute 'source ' . s:vimrc_dir . '/_general.vim'
endif

if filereadable(s:vimrc_dir . '/_keymaps.vim')
  execute 'source ' . s:vimrc_dir . '/_keymaps.vim'
endif

if filereadable(s:vimrc_dir . '/_filetypes.vim')
  execute 'source ' . s:vimrc_dir . '/_filetypes.vim'
endif

if filereadable(s:vimrc_dir . '/_functions.vim')
  execute 'source ' . s:vimrc_dir . '/_functions.vim'
endif

silent! colorscheme catppuccin_latte
set colorcolumn=130
set cursorline
set cursorlineopt=screenline
set nocursorcolumn

if executable('ag')
    set grepprg=ag\ --nogroup\ --nocolor
    set grepformat=%f:%l:%m
endif

if &term =~ "^xterm\\|^tmux\\|^screen"
    let &t_SI = "\eP\e[6 q\e\\"
    let &t_SR = "\eP\e[4 q\e\\"
    let &t_EI = "\eP\e[2 q\e\\"
endif
