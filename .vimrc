set nocompatible

let mapleader = " "
nnoremap <leader>c :call job_start(['tmux', 'send-keys', '-t', '1', 'make clean', 'C-m'])<CR>
nnoremap <leader>m :call job_start(['tmux', 'send-keys', '-t', '1', 'm', 'C-m'])<CR>
nnoremap <leader>r :call job_start(['tmux', 'send-keys', '-t', '1', 'make run', 'C-m'])<CR>

silent! execute pathogen#infect()

set runtimepath+=~/git/ultisnips

set viminfo='50,\"100,:20,%,n~/.viminfo

function! ResCur()
    if line("'\"") <= line("$")
        normal! g`"
        return 1
    endif
endfunction

augroup resCur
    autocmd!
    autocmd BufWinEnter * call ResCur()
augroup END

let g:UltiSnipsSnippetsDir="~/.vim/myUltiSnips"
let g:UltiSnipsSnippetDirectories = ['myUltiSnips']
"let g:UltiSnipsUsePythonVersion = 3
let g:UltiSnipsExpandTrigger = '<tab>'
let g:UltiSnipsListSnippets = '<c-tab>'
let g:UltiSnipsJumpForwardTrigger = '<c-j>'
let g:UltiSnipsJumpBackwardTrigger = '<c-k>'
"let g:UltiSnipsExpandTrigger = '<tab>'
"let g:UltiSnipsJumpForwardTrigger = '<tab>'
"let g:UltiSnipsJumpBackwardTrigger = '<s-tab>'

filetype on
filetype plugin on
syntax enable
syntax on
set smartindent
set cinoptions+=+0 
set number
set ruler
set hlsearch
"%!//#set hls
set mouse=a
if has("mouse_sgr")
    set ttymouse=sgr
else
    set ttymouse=xterm2
end
set backspace=indent,eol,start
:inoremap <Esc>Oq 1
:inoremap <Esc>Or 2
:inoremap <Esc>Os 3
:inoremap <Esc>Ot 4
:inoremap <Esc>Ou 5
:inoremap <Esc>Ov 6
:inoremap <Esc>Ow 7
:inoremap <Esc>Ox 8
:inoremap <Esc>Oy 9
:inoremap <Esc>Op 0
:inoremap <Esc>On .
:inoremap <Esc>OQ /
:inoremap <Esc>OR *
:inoremap <Esc>Ol +
:inoremap <Esc>OS -

let g:netrw_altv = 1
au BufReadPost *.cl set syntax=c


function! Tab_Completion()
  if col('.') > 1 && strpart( getline('.'), col('.') - 2, 1 ) =~ '^\w'
    return "\<C-N>"
  else
    return "\<Tab>"
  endif
endfunction

inoremap <Tab> <C-R>=Tab_Completion()<CR>
inoremap <expr> <CR> pumvisible() ? "\<C-y>" : "\<CR>"

" Move between buffers with tab
nnoremap <Tab> :bnext<CR>
nnoremap <S-Tab> :bprev<CR>

" Do not require to save buffers
set hidden

"if has("multi_byte")
"  if &termencoding == ""
"    let &termencoding = &encoding
"  endif
"  set encoding=utf-8
"  setglobal fileencoding=utf-8
"  "setglobal bomb
"  set fileencodings=ucs-bom,utf-8,latin1
"endif
"
"


filetype plugin indent on
"show existing tab with 4 spaces width
set tabstop=4
" when indenting with '>', use 4 spaces width
set shiftwidth=4
" On pressing tab, insert 4 spaces
set expandtab
" Larger buffer for copying
set viminfo='20,<1000

:imap ;; <Esc>
:imap :w<Enter> <Esc>:w<Enter>
:imap :wq<Enter> <Esc>:wq<Enter>



function! TmuxSend()
    let tex_file = expand('%:p')    " current file
    let tex_cmd = 'latexmk -pdf -interaction=nonstopmode -cd ' . tex_file
    let tmux_cmd = 'tmux send-keys -t vim_output.0 "' . tex_cmd . '" ENTER'
    let output = system(tmux_cmd)
endfunction

autocmd BufWrite *.tex :call TmuxSend()


" Scroll up by 1 line instead of 3
map <ScrollWheelUp> <C-Y>
imap <ScrollWheelUp> <C-X><C-Y>

" Scroll down by 1 line instead of 3
map <ScrollWheelDown> <C-E>
imap <ScrollWheelDown> <C-X><C-E>

" Avoid coursur at bottom or top
set scrolloff=4


" Set highlight color
highlight MkInfoBg guibg=#AED0AD ctermbg=195

augroup MkInfoHighlight
  autocmd!
  autocmd FileType tex syntax region mkInfoBlock 
        \ start="\\begin{mkinfo}" 
        \ end="\\end{mkinfo}" 
        \ keepend 
        \ containedin=ALLBUT,texComment 
        \ contains=TOP
  autocmd FileType tex highlight link mkInfoBlock MkInfoBg
augroup END


" PERSISTENT UNDO
set undofile                " Save undos after file closes
set undodir=$HOME/.vim/undo " where to save undo histories
set undolevels=1000         " How many undos
set undoreload=10000        " number of lines to save for undo
