#!/usr/bin/env bash
set -euo pipefail

# Minimal but feature-complete Vim setup for macOS (Vimscript-only; works with system Vim 9.x without +lua)
# Installs: brew deps, vim-plug, ~/.vimrc, coc-settings.json, creates dirs.
# After running, open Vim and run: :PlugInstall  then :CocInstall <extensions>

log() { printf "\n==> %s\n" "$1"; }

# --------- 0) Preconditions ----------
if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This script is intended for macOS."
  exit 1
fi

# --------- 1) Homebrew + deps ----------
if ! command -v brew >/dev/null 2>&1; then
  log "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

log "Updating Homebrew"
brew update >/dev/null

log "Installing dependencies"
brew install git ripgrep fd node >/dev/null || true

# Optional: install Homebrew Vim (uncomment if you want)
# brew install vim >/dev/null || true

# --------- 2) Create Vim directories ----------
log "Creating Vim directories"
mkdir -p "${HOME}/.vim"/{autoload,plugged,undo,backup,swap}

# --------- 3) Install vim-plug ----------
log "Installing vim-plug"
curl -fLo "${HOME}/.vim/autoload/plug.vim" --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# --------- 4) Backup existing configs ----------
timestamp="$(date +%Y%m%d_%H%M%S)"
if [[ -f "${HOME}/.vimrc" ]]; then
  log "Backing up existing ~/.vimrc to ~/.vimrc.bak.${timestamp}"
  cp "${HOME}/.vimrc" "${HOME}/.vimrc.bak.${timestamp}"
fi

if [[ -f "${HOME}/.vim/coc-settings.json" ]]; then
  log "Backing up existing ~/.vim/coc-settings.json to ~/.vim/coc-settings.json.bak.${timestamp}"
  cp "${HOME}/.vim/coc-settings.json" "${HOME}/.vim/coc-settings.json.bak.${timestamp}"
fi

# --------- 5) Write ~/.vimrc ----------
log "Writing ~/.vimrc"
cat > "${HOME}/.vimrc" <<'VIMRC'
set nocompatible

" ---------- Basics ----------
set number relativenumber
set hidden
set mouse=a
set clipboard=unnamedplus
set updatetime=200
set signcolumn=yes
set splitright splitbelow
set termguicolors
set scrolloff=5
set incsearch hlsearch ignorecase smartcase

set undofile
set undodir=~/.vim/undo//
set backupdir=~/.vim/backup//
set directory=~/.vim/swap//

filetype plugin indent on
syntax on

set expandtab
set shiftwidth=2
set tabstop=2

let mapleader=" "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>h :nohlsearch<CR>

" ---------- Plugins ----------
call plug#begin('~/.vim/plugged')

" Theme + statusline
Plug 'morhetz/gruvbox'
Plug 'itchyny/lightline.vim'

" Git
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'

" File tree
Plug 'preservim/nerdtree'

" Fuzzy finder + grep
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Editing helpers
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'jiangmiao/auto-pairs'

" LSP + completion
Plug 'neoclide/coc.nvim', {'branch': 'release'}

call plug#end()

" ---------- Theme/UI (after plugins) ----------
set background=dark
silent! colorscheme gruvbox
let g:lightline = { 'colorscheme': 'wombat' }

" ---------- NERDTree/FZF ----------
nnoremap <leader>e :NERDTreeToggle<CR>
nnoremap <leader>ef :NERDTreeFocus<CR>

nnoremap <leader>f :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>/ :Rg<CR>

" ---------- CoC ----------
inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ coc#expandableOrJumpable() ? "\<TAB>" :
      \ "\<TAB>"
inoremap <silent><expr> <S-TAB>
      \ pumvisible() ? "\<C-p>" : "\<C-h>"

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gr <Plug>(coc-references)
nmap <silent> K  :call CocActionAsync('doHover')<CR>
nmap <leader>rn <Plug>(coc-rename)
nmap <leader>ca <Plug>(coc-codeaction)
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)
VIMRC

# --------- 6) Write coc-settings.json ----------
log "Writing ~/.vim/coc-settings.json"
mkdir -p "${HOME}/.vim"
cat > "${HOME}/.vim/coc-settings.json" <<'JSON'
{
  "suggest.noselect": true,
  "diagnostic.virtualText": true,
  "diagnostic.checkCurrentLine": true
}
JSON

# --------- 7) Print next steps ----------
log "Done"
cat <<'NEXT'
Next steps:

1) Open Vim and install plugins:
   :PlugInstall
   (then restart Vim)

2) Install CoC language extensions (examples):
   :CocInstall coc-json coc-tsserver coc-pyright coc-go

Useful keys (leader = Space):
- Toggle NERDTree:    <Space> e
- Focus NERDTree:     <Space> ef
- Files (fzf):        <Space> f
- Buffers (fzf):      <Space> b
- Ripgrep search:     <Space> /
- Go to definition:   gd
- Rename:             <Space> rn
- Code actions:       <Space> ca
- Diagnostics prev/next: [g / ]g
NEXT

