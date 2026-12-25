# ─── Homebrew ────────────────────────────────────────────────────────
# Keep this first: most interactive CLI tools are installed by Homebrew.
for brew_prefix in /opt/homebrew /usr/local /home/linuxbrew/.linuxbrew; do
    if [[ -x "$brew_prefix/bin/brew" ]]; then
        eval "$("$brew_prefix/bin/brew" shellenv zsh)"
        break
    fi
done
unset brew_prefix


# ─── PATH ────────────────────────────────────────────────────────────
# Add user-installed commands, including pipx apps.
typeset -U path
path+=("$HOME/.local/bin")

# Only source trusted, shell-compatible exports.
if [[ -r "$HOME/.env" ]]; then
    source "$HOME/.env"
fi


# ─── History ─────────────────────────────────────────────────────────
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt EXTENDED_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY


# ─── Keybindings ─────────────────────────────────────────────────────
bindkey -e

# ↑ / ↓ search history using the prefix already typed.
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search


# ─── Colors ──────────────────────────────────────────────────────────
# GNU coreutils colors; Homebrew prefixes the commands with g on macOS.
if command -v dircolors &>/dev/null; then
    eval "$(dircolors -b)"
elif command -v gdircolors &>/dev/null; then
    eval "$(gdircolors -b)"
fi

# ─── Zsh completion ──────────────────────────────────────────────────
# Homebrew zsh-completions must be in fpath before compinit.
if [[ -n "$HOMEBREW_PREFIX" && -d "$HOMEBREW_PREFIX/share/zsh-completions" ]]; then
    fpath=("$HOMEBREW_PREFIX/share/zsh-completions" $fpath)
fi

# Interactive completion menu with arrow-key navigation.
zmodload zsh/complist

autoload -Uz compinit
compinit

# Case-insensitive / forgiving matching.
zstyle ':completion:*' matcher-list \
    'm:{a-zA-Z}={A-Za-z}' \
    'r:|[._-]=* r:|=* l:|=*'

zstyle ':completion:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*' verbose true

# Reuse GNU LS_COLORS for completion results.
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}


# ─── Autosuggestions ─────────────────────────────────────────────────
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

if [[ -n "$HOMEBREW_PREFIX" && -r "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
    source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi


# ─── fzf ─────────────────────────────────────────────────────────────
if command -v fzf &>/dev/null; then
    eval "$(fzf --zsh)"

    export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

    # Use fd only as fzf's backend. It does not replace find.
    if command -v fd &>/dev/null; then
        export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
    fi
fi


# ─── Directory stack ─────────────────────────────────────────────────
# Session-local recent dirs. Use `d` to list; jump with `cd -N`.
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_MINUS

d() {
    dirs -v | head -n 10
}


# ─── zoxide ──────────────────────────────────────────────────────────
if command -v zoxide &>/dev/null; then
    eval "$(zoxide init zsh)"
fi


# ─── Aliases ─────────────────────────────────────────────────────────
if [[ "$OSTYPE" == darwin* ]]; then
    alias ls='ls -G'
else
    alias ls='ls --color=auto'
fi

if command -v eza &>/dev/null; then
    alias l='eza -lh --git'
    alias ll='eza -lah --git'
    alias lt='eza --tree'
    alias lt2='lt --level=2'
else
    alias l='ls -lh'
    alias ll='ls -lah'
fi


# ─── Starship prompt ─────────────────────────────────────────────────
if command -v starship &>/dev/null; then
    eval "$(starship init zsh)"
else
    PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '
fi

# Load machine-specific aliases and functions before syntax highlighting.
if [[ -r "$HOME/.zshrc.local" ]]; then
    source "$HOME/.zshrc.local"
fi


# ─── Syntax highlighting ─────────────────────────────────────────────
# Keep this last so it sees widgets created by completion/fzf/etc.
if [[ -n "$HOMEBREW_PREFIX" && -r "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
    source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi
