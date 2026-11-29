export CRYPTOGRAPHY_OPENSSL_NO_LEGACY=1
export CHROME_EXECUTABLE='/usr/bin/google-chrome-stable'
export SOCLAAS_API_KEY='clsk_vBJDEUQ3_YSVuPujJ4dqxGlJE5pvpaU2J83gv3g1lp_-26A8tYiE'
export SOCLAAS_MODEL='default'
export SOCLAAS_BASE_URL='https://soclaas-api.comp.nus.edu.sg/v1'

typeset -U path PATH
path=(
  "$HOME/bin"
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  "$HOME/.pub-cache/bin"
  "$HOME/.grok/bin"
  $path
)
export PATH

# --- Sys Info ---
fastfetch -c neofetch

# --- Zinit Setup ---
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# --- Plugins & Snippets (Turbo Mode) ---
zinit wait lucid for \
  atinit"ZINIT[COMPINIT_OPTS]=-C; zicompinit; zicdreplay" \
    zdharma-continuum/fast-syntax-highlighting \
  blockf \
    zsh-users/zsh-completions \
  atload"!_zsh_autosuggest_start" \
    zsh-users/zsh-autosuggestions \
  Aloxaf/fzf-tab

zinit wait lucid for \
  OMZP::git \
  OMZP::sudo \
  OMZP::archlinux \
  OMZP::command-not-found

# --- Keybindings ---
bindkey -v
export KEYTIMEOUT=1
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# --- History ---
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory sharehistory hist_ignore_space hist_ignore_all_dups \
       hist_save_no_dups hist_ignore_dups hist_find_no_dups

# --- Completion Styling ---
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# --- Aliases ---
alias ls='eza --icons --group-directories-first'
# alias ll='eza -la --icons --git --group-directories-first'
# alias la='eza -a --icons --group-directories-first'
# alias lt='eza --tree --level=2 --icons'
alias vim='nvim'
alias c='clear'
alias grep='rg'
alias cat='bat'

# --- Shell Integrations & Prompt ---
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"
eval "$(starship init zsh)"
