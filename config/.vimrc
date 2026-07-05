" =====================================================================
" GENERAL SETTINGS & REMOTE FAULT-TOLERANCE
" =====================================================================

" Enable syntax highlighting natively
syntax on

" Ensure UTF-8 encoding for clean character rendering over SSH tunnels
set encoding=utf-8

" Fix backspace behavior so it works predictably across different Linux distros
set backspace=indent,eol,start

" Disable swap and backup files.
" (Crucial for Cloud: Prevents the annoying "Swap file already exists" crash
" warnings when a lab member's SSH connection abruptly drops mid-edit)
set noswapfile
set nobackup
set nowritebackup


" =====================================================================
" LINE NUMBERS & DISPLAY
" =====================================================================

" Enable line numbers (Requested)
set number

" Highlight the line the cursor is currently on for easier navigation
set cursorline

" Always display the status bar at the bottom of the screen
set laststatus=2

" Set a dark background and load a universally built-in clean theme
set background=dark
silent! colorscheme desert


" =====================================================================
" TABS & INDENTATION (2-Space Standard)
" =====================================================================

" Number of spaces that a <Tab> visualizes as (Requested)
set tabstop=2

" Number of spaces used for automatic indentation steps (Requested)
set shiftwidth=2

" Number of spaces a <Tab> counts for while executing editing operations
set softtabstop=2

" Convert literal tabs into spaces automatically (highly recommended for code consistency)
set expandtab

" Enable smart automatic indentation when hitting Enter on code blocks
set autoindent
set smartindent


" =====================================================================
" SEARCH OPTIMIZATIONS
" =====================================================================

" Highlight all matching search results
set hlsearch

" Jump to matches instantly as you type out the search query
set incsearch

" Ignore case when searching lowercase strings...
set ignorecase
" ...but automatically switch to case-sensitive if an uppercase letter is typed
set smartcase

" Clear search highlights easily by hitting the Escape key twice in Normal mode
nnoremap <Esc><Esc> :noh<CR>


" =====================================================================
" REMOTE SSH PERFORMANCE TWEAKS
" =====================================================================

" Tell Vim to optimize screen redrawing for fast terminal connections
set ttyfast

" Postpone redrawing the screen while running macros (prevents UI stutter over SSH)
set lazyredraw


" =====================================================================
" MOUSE & MAC OS CLIPBOARD WORKAROUNDS
" =====================================================================

" Enable mouse support in Normal and Visual modes for easy scrolling
set mouse=r

" ---------------------------------------------------------------------
" MAC OS MOUSE-COPY NOTE:
" Because 'mouse' mode is active, dragging your mouse natively triggers 
" Vim's internal visual selection instead of your Mac's terminal selection.
"
" -> To bypass Vim and copy text straight to your Mac clipboard:
"    Hold down the [Option] (⌥) key on your keyboard while selecting text 
"    with your mouse, then press Cmd+C as usual.
" ---------------------------------------------------------------------
