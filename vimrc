filetype plugin indent on " filetype detection + plugins + indentation
syntax on " syntax highlighting

set number " show line numbers

" Encoding
set encoding=utf-8 " internal encoding
set fileencodings=ucs-bom,utf-8,gb18030,default " file encoding detection order

" UI
set showmatch " highlight matching brackets
set showcmd " show partial commands
set wildmenu " command-line completion menu
set wildmode=longest:full,full " command-line completion behavior

set laststatus=2 " always show status line
set statusline=[%n]\ %<%.99f\ %h%w%m%r%y\ %=%-16.(%l,%c-%v%)\ [%{&fenc!=''?&fenc:&enc}]\ %P

set backspace=indent,eol,start " normal backspace behavior

" Search
set hlsearch " highlight search matches
set incsearch " search while typing
set ignorecase " case-insensitive by default
set smartcase " case-sensitive when query contains uppercase

" Indentation
set autoindent " keep current indentation
set tabstop=4 " display tab as 4 spaces
set shiftwidth=4 " indentation width
set softtabstop=4 " Tab/Backspace width in insert mode
set expandtab " insert spaces instead of tab characters

" Commenting
silent! packadd comment " gcc toggles current line; gc works with motions/selections

" Colors
colorscheme desert " built-in color scheme
