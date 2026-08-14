export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
plugins=(git)

source $ZSH/oh-my-zsh.sh


eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"


export PATH="$HOME/.config/composer/vendor/bin:$PATH"

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# lsd aliases (don't shadow the base command)
alias lt="lsd --tree"

# vapi
export VAPI_INSTALL="$HOME/.vapi"
export PATH="$VAPI_INSTALL/bin:$PATH"
export MANPATH="$HOME/.vapi/share/man:$MANPATH"

# OpenClaw Completion
source "/home/friedrich/.openclaw/completions/openclaw.zsh"
fpath+=${ZDOTDIR:-~}/.zsh_functions
export PATH="$PATH:$HOME/.dotnet/tools"

[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"


# Added by Antigravity CLI installer
export PATH="/home/friedrich/.local/bin:$PATH"

# SentraCX: ASP.NET Core HTTPS dev certificate trust (added by scripts/trust-dev-cert.sh)
export SSL_CERT_DIR="$HOME/.aspnet/dev-certs/trust:/etc/ssl/certs"
export NODE_EXTRA_CA_CERTS="$HOME/.aspnet/dev-certs/https-dev-cert.pem"
antigravity() {
  command setsid antigravity "$@" > /dev/null 2>&1 &
  disown
}

# Android SDK
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/emulator
export JAVA_HOME=/snap/android-studio/236/jbr

# opencode
export PATH=/home/friedrich/.opencode/bin:$PATH

# GitHub Copilot CLI
alias '??'='gh copilot suggest'
alias '?!'='gh copilot explain'

# Starship prompt (replaces oh-my-zsh theme)
eval "$(starship init zsh)"
