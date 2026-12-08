let g:lightline = {
            \ 'colorscheme': 'catppuccin_latte',
            \ 'active': {
            \   'left': [ [ 'mode', 'paste' ], [ 'fugitive', 'filename' ], [ 'package' ] ],
            \   'right': [ [ 'lineinfo' ], ['percent'], [ 'fileformat', 'fileencoding', 'filetype' ] ]
            \ },
            \ 'component_function': {
            \   'fugitive': 'LightlineFugitive',
            \   'filename': 'LightlineFilename',
            \   'fileformat': 'LightlineFileformat',
            \   'filetype': 'LightlineFiletype',
            \   'fileencoding': 'LightlineFileencoding',
            \   'mode': 'LightlineMode',
            \   'package': 'LightlinePackage',
            \ },
            \ 'subseparator': { 'left': '|', 'right': '|' }
            \ }

function! LightlineModified()
    return &ft ==# 'help' ? '' : &modified ? '+' : &modifiable ? '' : '-'
endfunction

function! LightlineReadonly()
    return &ft !~? 'help' && &readonly ? 'RO' : ''
endfunction

function! LightlineFilename()
    let fname = expand('%:t')
    return fname =~# '^__Tagbar__' ? '' :
                \ (LightlineReadonly() !=# '' ? LightlineReadonly() . ' ' : '') .
                \ (fname !=# '' ? fname : '[No Name]') .
                \ (LightlineModified() !=# '' ? ' ' . LightlineModified() : '')
endfunction

function! LightlinePackage()
    return &ft ==# 'go' ? go_package#Name() : ''
endfunction

function! LightlineFugitive()
    try
        if expand('%:t') !~? 'Tagbar' && exists('*FugitiveHead')
            let mark = "\ue0a0 "
            let branch = FugitiveHead()
            return branch !=# '' ? mark.branch : ''
        endif
    catch
    endtry
    return ''
endfunction

function! LightlineFileformat()
    return winwidth(0) > 70 ? &fileformat : ''
endfunction

function! LightlineFiletype()
    return winwidth(0) > 70 ? (&filetype !=# '' ? &filetype : 'no ft') : ''
endfunction

function! LightlineFileencoding()
    return winwidth(0) > 70 ? (&fenc !=# '' ? &fenc : &enc) : ''
endfunction

function! LightlineMode()
    let fname = expand('%:t')
    return fname =~# '^__Tagbar__' ? 'Tagbar' :
                \ winwidth(0) > 60 ? lightline#mode() : ''
endfunction

let g:tagbar_status_func = 'TagbarStatusFunc'

function! TagbarStatusFunc(current, sort, fname, ...) abort
    return lightline#statusline(0)
endfunction

