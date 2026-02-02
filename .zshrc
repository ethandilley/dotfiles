if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# keybinds
# Ctrl+Arrow word movement
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# Home / End keys
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line


# general aliases
alias ls='ls --color'
alias k='kubectl'
alias sv='source .venv/bin/activate'
alias dc='docker compose'
alias dk='docker'
alias dke="docker exec -it \$(docker ps --format '{{.ID}}\t{{.Names}}\t{{.Image}}' | fzf | awk '{print \$1}') sh"


# tmux aliases
alias to='s=$(tmux ls 2>/dev/null | sed "s/:.*//" | fzf --prompt="tmux session > "); [ -n "$s" ] && tmux attach -t "$s"'
alias tc='s=$(tmux ls 2>/dev/null | sed "s/:.*//" | fzf --prompt="kill tmux session > "); [ -n "$s" ] && tmux kill-session -t "$s"'
alias tm='tmux new-session -A -s "$(basename "$PWD")"'

# kubernetes aliases
alias kgp='kubectl get pods'
alias kd='k describe'
alias kl='k logs'
alias ke='kubectl exec -it \
$(kubectl get pods -n "$(kubectl config view --minify --output jsonpath={..namespace} 2>/dev/null || echo default)" \
-o name | sed "s|pod/||" | fzf) \
-n "$(kubectl config view --minify --output jsonpath={..namespace} 2>/dev/null || echo default)" -- sh'

# github aliases
unalias gc 2>/dev/null
gc() { git commit -m "$*"; }
alias gs='git status'



# env vars

# paths
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH="$PATH:$HOME/.cargo/env"
export XDG_CONFIG_HOME="$HOME/.config"


# set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# load zinit
source "${ZINIT_HOME}/zinit.zsh"

# add in Powerlevel10k
zinit ice depth=1; zinit light romkatv/powerlevel10k

# add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# add in snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found

# load completions
autoload -Uz compinit && compinit
zinit cdreplay -q

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# history settings
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':compleRegulartion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Shell integrations
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh
eval "$(zoxide init --cmd cd zsh)"

# pnpm
export PNPM_HOME="/home/ethan/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

. "$HOME/.local/bin/env"
