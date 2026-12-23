" Where to put new settings (use the first rule that applies):
"
" - Only affects one type of file: `after/ftplugin/<type>.vim`
" - More than a few lines long, e.g. a function: `plugin/<feature>.vim`
" - Configures a third-party plugin: below its `Plug` line in this file
" - Key mappings: `after/plugin/map.vim`
" - Anything else: whichever section of this file describes it best
"
" To try something out, put it in `plugin/scratch.vim`, which git ignores.

" Plugins {{{1
" =======
" Third-party plugins, and those of my own that are meant for others to use.  
" Each is followed by any options that configure it.

" Use my local copy of a plugin if there is one, so that edits take effect 
" immediately.  Otherwise, install the plugin from GitHub.
function! s:PlugLocal(name)
  let l:path = expand('~/hacking/projects/' . a:name)
  if isdirectory(l:path)
    Plug l:path
  else
    Plug 'kalekundert/' . a:name
  endif
endfunction

call plug#begin()

" Files and navigation {{{2
Plug 'vim-scripts/FSwitch'
Plug 'aperezdc/vim-template'
  let g:templates_directory = split(&runtimepath, ',')[0] . '/templates'
  let g:templates_global_name_prefix = 'template'
Plug 'gioele/vim-autoswap'
  set title titlestring=
Plug 'jamessan/vim-gnupg'
Plug 'ReekenX/vim-rename2'
Plug 'tpope/vim-fugitive'

" Editing {{{2
Plug 'chrisbra/matchit'
Plug 'michaeljsmith/vim-indent-object'
Plug 'tommcdo/vim-lion'
Plug 'tpope/vim-abolish'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-speeddating'
Plug 'tpope/vim-surround'
  " Use a backtick to put a selection inside an ReST inline pre-formatted tag.
  let g:surround_96 = "`\r`"
Plug 'tpope/vim-unimpaired'
Plug 'vim-scripts/VisIncr'

" Searching and replacing {{{2
Plug 'markonm/traces.vim'

" Folding {{{2
call s:PlugLocal('vim-coiled-snake-heavy-duty')
Plug 'Konfekt/FastFold'
  let g:fastfold_minlines = 0

" Specific file types {{{2
call s:PlugLocal('vim-nestedtext')
  let g:nestedtext_folding = 1
call s:PlugLocal('vim-prima-facie')
Plug 'cespare/vim-toml'
Plug 'hail2u/vim-css3-syntax'
Plug 'JamshedVesuna/vim-markdown-preview'
  let vim_markdown_preview_github=1
Plug 'lepture/vim-jinja'
Plug 'lervag/vimtex'
Plug 'lifepillar/vim-colortemplate'
Plug 'LukeGoodsell/nextflow-vim'
Plug 'pangloss/vim-javascript', {'for': ['javascript', 'javascript.jsx']}
  let g:javascript_plugin_jsdoc = 1
Plug 'psf/black', {'branch': 'stable'}
Plug 'rust-lang/rust.vim'
  let g:rust_fold = 2
Plug 'tpope/vim-markdown'
  let g:markdown_folding = 1

" 2024/05/14: I commented out everything having to do with vim-lsp, because it 
" was causing a weird warning I couldn't understand or fix.
" Plug 'prabirshrestha/vim-lsp'
" Plug 'mattn/vim-lsp-settings'

" Vim itself {{{2
Plug 'tpope/vim-characterize'
Plug 'tpope/vim-scriptease'
Plug 'vim-scripts/cmdalias.vim'

" }}}2

call plug#end()
filetype plugin indent on

" Reading and writing files {{{1
" =========================
" Anything that affects how files are found, loaded, or saved, e.g. encodings, 
" backups, the working directory.

set encoding=utf-8
set fileformat=unix
set fileformats=unix
set nobackup
set autoread
set autowrite
set wildignore=*.swp,*.pyc,*.class

" Make the working directory follow the current file, e.g. so that `:e` is 
" relative to that file.
augroup vimrc
  autocmd!
  autocmd BufEnter * lcd %:p:h
augroup END

" Typing and formatting text {{{1
" ==========================
" Anything that affects what gets saved in the file, e.g. indentation, hard 
" wrapping, completion, spelling.

set backspace=indent,eol,start
set cpoptions+=I

set autoindent
set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2

set textwidth=79
set formatoptions=t,croq,wnl
let &formatlistpat='^\s*\[\?\([0-9]\+\|[a-z]\|[iv]\+\)[\].:)}]\s\+\|^\s*[-*]#\?\s\+\|^\.\.\s\|^\s*\[[Xx ]\]\s'

" Use popups instead of preview windows.
" Commented this out because it doesn't work with nvim...
"set previewpopup=height:10,width:60
set completeopt-=preview

set nospell
set spellcapcheck=''
set spelllang=en_us

" Searching and replacing {{{1
" =======================
" Anything that affects `/`, `?`, or `:s`.

set gdefault
set ignorecase
set smartcase
set incsearch
set nohlsearch

" Appearance {{{1
" ==========
" Anything that only affects what's on the screen, or how to interact with it, 
" e.g. colors, soft wrapping, folding, the status line, the mouse.

set laststatus=2
set listchars=tab:→\ ,trail:·
set nonumber
set ruler
set shortmess+=I
set showcmd

" Soft wrapping
set nowrap
set linebreak
set breakindent
set breakindentopt=sbr,shift:4
set showbreak=→\ 
set display+=lastline

" Folding
set foldmethod=marker

" Scrolling
set lazyredraw
set scrolloff=0
set sidescroll=0
set sidescrolloff=0

" Mouse and GUI
set mouse=
set mousehide
set guifont=Monospace\ 10
set guioptions=ic

" Options for the syntax files that come with vim
let g:sh_fold_enabled = 3
let r_syntax_folding = 1
let python_no_builtin_highlight = 1

" Colors.  The color scheme has to come after the options that affect it.
set t_Co=256
set termguicolors
if has('gui_running')
  set background=light
else
  set background=dark
endif
colorscheme solarized8_kbk
syntax enable

" Custom commands {{{1
" ===============
command! Rc source $MYVIMRC
command! R 0r
command! MD %!mdformat - --wrap 72

" Don't actually write the buffer if nothing has changed.
fun! SetupCommandAlias(from, to)
  exec 'cnoreabbrev <expr> '.a:from
        \ .' ((getcmdtype() is# ":" && getcmdline() is# "'.a:from.'")'
        \ .'? ("'.a:to.'") : ("'.a:from.'"))'
endfun
call SetupCommandAlias("w", "up")
call SetupCommandAlias("wq", "x")

" Sometimes I accidentally type upper case letters in these commands, and 
" that's ok.  Map to up/x so that my compulsive saving doesn't cause things to 
" recompile unnecesarily.
command! W up
command! Q q
command! Wq x
command! WQ x

" vim: nofoldenable
