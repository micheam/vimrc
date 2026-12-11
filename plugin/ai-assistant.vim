vim9script

nnoremap <Leader>ai :Assistant<Space>
nnoremap <Leader>a :Assistant<CR>

# complete
g:ai_assistant_complete_enable = 1
inoremap <expr> <Tab> ai_assistant_complete#Visible() ? "\<Cmd>call ai_assistant_complete#Accept()\<CR>" : "\<Tab>"
inoremap <M-]> <Cmd>call ai_assistant_complete#Next()<CR>
inoremap <M-[> <Cmd>call ai_assistant_complete#Prev()<CR>
inoremap <M-\> <Cmd>call ai_assistant_complete#Trigger()<CR>
g:ai_assistant_complete_block_profile = 'block'
inoremap <M-CR> <Cmd>call ai_assistant_complete#TriggerBlock()<CR>
inoremap <C-E> <Cmd>call ai_assistant_complete#Dismiss()<CR>

defcompile
