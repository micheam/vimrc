autocmd BufNewFile,BufRead *.rest setfiletype rest


" スペース 2 つでインデントするファイルタイプ
augroup filetype_indent2
  autocmd!
  autocmd FileType javascript,nim,sh,scss,vue
        \ setlocal expandtab tabstop=2 softtabstop=2 shiftwidth=2 autoindent smartindent
augroup END
