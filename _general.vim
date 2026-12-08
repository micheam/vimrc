vim9script

set shell=bash
set helplang=ja,en
set hlsearch
set incsearch
set ignorecase
set smartcase
set noswapfile
set hidden
set tabstop=4
set shiftwidth=4
set expandtab
set wrap
set listchars=tab:»-,trail:.,eol:$
set nrformats-=octal
set foldmarker={{{,}}}
set foldmethod=marker
set scrolloff=999 # ウィンドウの中央に固定
set signcolumn=yes #number,yes,no,auto
set number

# grep後に自動でQuickFixWindowを開く 
autocmd QuickfixCmdPost make,grep,vimgrep belowright cwindow

# エンコード設定 
set fileencodings=ucs-bom,utf-8,iso-2022-jp,sjis,cp932,euc-jp,cp20932

# クリップボードを使用する 
set clipboard^=unnamed,unnamedplus

# 自動改行 textwide 
set textwidth=0

# 対応括弧に'<'と'>'のペアを追加 
set matchpairs& matchpairs+=<:>
set virtualedit=all     # カーソルを文字が存在しない部分でも動けるようにする

# set mune off 
set guioptions-=m
set guioptions-=T
set guioptions-=r
set guioptions-=R
set guioptions-=l
set guioptions-=L
set guioptions-=b

# spell check
set spelllang=en,cjk
set nospell
