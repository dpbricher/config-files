# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html

$env.EDITOR = "vim"
$env.KUBECONFIG = [$env.KUBECONFIG? $"($env.HOME)/.kube/config"] | compact -e | str join ":"
$env.XDG_CONFIG_HOME = $"($env.HOME)/.xdg-config"

# enable buildkit for Docker
$env.DOCKER_BUILDKIT = 1
# and for Docker Compose
$env.COMPOSE_DOCKER_CLI_BUILD = 1

# need this because of Cloudflare Gateway (work laptop system store has them, but by default node does not)
$env.NODE_OPTIONS = "--use-system-ca"

$env.path ++= ["~/.npm-global/bin"]

alias g = git
alias j = jj

alias d = docker
alias dc = docker compose
alias k = kubectl
alias o = xdg-open

def ccd [] { pwd | xclip -selection clipboard }

source ~/.kube-aliases.nu
