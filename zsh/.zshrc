# Zsh configuration

# Path to oh-my-zsh installation (if using)
# export ZSH="$HOME/.oh-my-zsh"

# Set editor
export EDITOR='vim'
export VISUAL='vim'

# Go configuration
export GOPATH="$HOME/go"
export PATH="$PATH:$GOPATH/bin"

# User binaries
export PATH="$HOME/bin:$PATH"

# Homebrew (macOS ARM)
if [ -d "/opt/homebrew/bin" ]; then
    export PATH="/opt/homebrew/bin:$PATH"
fi

# History configuration
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# Enable command auto-correction
setopt CORRECT

# Enable completion
autoload -Uz compinit
compinit

# Aliases
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'

# Git aliases (if not using git aliases)
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'

# Development aliases
alias tf='terraform'
alias k='kubectl'
alias d='docker'
alias dc='docker-compose'

# Go aliases
alias got='go test ./...'
alias gob='go build'
alias gor='go run'

# Claude Code
alias claude='claude-code'

# Prompt
# Simple prompt showing current directory and git branch
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats '%b '
setopt PROMPT_SUBST
PROMPT='%F{blue}%~%f %F{yellow}${vcs_info_msg_0_}%f%# '

# Load local configuration if it exists
if [ -f ~/.zshrc.local ]; then
    source ~/.zshrc.local
fi
