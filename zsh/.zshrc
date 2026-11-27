export PATH="$HOME/.local/bin:$PATH"

export EDITOR="vim"


# Initialize Zsh Completions
autoload -Uz compinit
compinit -d ~/.cache/zcompdump

# Initialize the fzf shell integrations
source <(fzf --zsh)

# Starship
eval "$(starship init zsh)"

# Vi mode
set -o vi

. "$HOME/.atuin/bin/env"

eval "$(atuin init zsh)"

# Zoxide
eval "$(zoxide init zsh)"

# fnm mac
FNM_PATH="/opt/homebrew/opt/fnm/bin"
if [ -d "$FNM_PATH" ]; then
  eval "`fnm env`"
fi

# fnm linux
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "`fnm env`"
fi

# brew
if [ -d "/home/linuxbrew/.linuxbrew/bin" ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

if [[ "$OSTYPE" == "darwin"* ]]; then
    # 2. Check if the 'brew' command is available
    if command -v brew &> /dev/null; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
fi

alias lt="eza -l --tree --level 1 --icons=always --all"
alias cdq="z"
alias kiro="kiro-cli --v3"
alias zlj="zellij"

# Sheldon
eval "$(sheldon source)"

# fnm
FNM_PATH="/home/nam_pham/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --shell zsh)"
fi
