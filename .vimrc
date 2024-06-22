" .vimrc

packadd! dracula
syntax enable
colorscheme dracula

if has("gui_running")
    set guifont=FiraCode Nerd Font Mono:h14
endif

set autoindent " copy indent from last line when starting new line
set background=dark
set backspace=indent,eol,start
set cursorline " highlight current line
set diffopt=filler " add vertical spaces to keep right and left aligned
set diffopt+=iwhite " ignore whitespace changes (focus on code changes)
set encoding=utf-8 nobomb " BOM often causes trouble
set esckeys " allow cursor keys in insert mode
set expandtab " expand tabs to spaces
set formatoptions=
set formatoptions+=c " format comments
set formatoptions+=r " continue comments by default
set formatoptions+=o " make comment when using o or O from comment line
set formatoptions+=q " format comments with gq
set formatoptions+=n " recognize numbered lists
set formatoptions+=2 " use indent from 2nd line of a paragraph
set formatoptions+=l " don't break lines that are already long
set formatoptions+=1 " break before 1-letter words
set history=1000 " increase history from 20 default to 1000
set hlsearch " highlight searches
set incsearch " highlight dynamically as pattern is typed
set lazyredraw " don't redraw when we don't have to
set magic " enable extended regexes
set noerrorbells " disable error bells
set nojoinspaces " only insert single space after a '.', '?' and '!' with a join command
set nowrap " do not wrap lines
set nu " enable line numbers
set report=0 " show all changes
set ruler " show the cursor position
set scrolloff=3 " start scrolling three lines before horizontal border of window
set shiftwidth=4 " the # of spaces for indenting
set shortmess=atI " don't show the intro message when starting vim
set sidescrolloff=3 " start scrolling three columns before vertical border of window
set smartcase " ignore 'ignorecase' if search patter contains uppercase characters
set smarttab " at start of line, <tab> inserts shiftwidth spaces, <bs> deletes shiftwidth spaces
set softtabstop=4 " tab key results in 4 spaces
set splitbelow " new window goes below
set splitright " new windows goes right
set switchbuf=""
set title " show the filename in the window titlebar
set ttyfast " send more characters at a given time
set ttymouse=xterm " set mouse type to xterm
set t_Co=256
set visualbell " use visual bell instead of audible bell (annnnnoying)
set wildchar=<TAB> " character for CLI expansion (TAB-completion)
set wildmenu " hitting TAB in command mode will show possible completions above command line
set wildmode=list:longest " complete only until point of ambiguity
set winminheight=0 " allow splits to be reduced to a single line
set wrapscan " searches wrap around end of file

