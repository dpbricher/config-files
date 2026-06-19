# editor
export EDITOR=vim
export ZSH_TMUX_AUTOSTART=true

source /home/deanr/.antigen/antigen.zsh

if [[ -f ~/.antigen/init.zsh ]]; then
  source ~/.antigen/init.zsh
else
  # Load the oh-my-zsh's library.
  antigen use oh-my-zsh

  # Bundles from the default repo (robbyrussell's oh-my-zsh).
  antigen bundle jump

  # Syntax highlighting bundle.
  antigen bundle zsh-users/zsh-syntax-highlighting

  # Bundle tmux plugin solely for autostart
  antigen bundle tmux

  # Load the theme.
  antigen theme robbyrussell

  # Tell antigen that you're done.
  antigen apply

  # Generate the static cache file for next time
  antigen cache-gen
fi

# aliases
unalias grep

alias g="git"
alias j="jj"

alias mg="jump"
alias ma="mark"
alias md="unmark"
alias ml="marks"

alias d="docker"
alias dc="docker compose"
alias k="kubectl"
alias o="xdg-open"

alias ccd="pwd | xclip -selection clipboard"
alias dls='docker ps --format "table {{.ID}}\t{{.Image}}\t{{.Status}}\t{{.Names}}"'
alias dcls='docker compose ps --format "table {{.Name}}\t{{.Image}}\t{{.Service}}\t{{.Status}}\t{{.Ports}}"'

export KUBECONFIG="$KUBECONFIG:/home/deanr/.kube/config"
export PATH=~/.npm-global/bin:$PATH
export XDG_CONFIG_HOME="$HOME/.xdg-config"

# enable buildkit for Docker
export DOCKER_BUILDKIT=1
# and for Docker Compose
export COMPOSE_DOCKER_CLI_BUILD=1
# need this because of Cloudflare Gateway (work laptop system store has them, but by default node does not)
export NODE_OPTIONS="--use-system-ca"

source ~/.kube-aliases.zsh
