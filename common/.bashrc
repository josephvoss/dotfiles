# .bashrc
# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# Clear/Add smart card using the opensc libraries
ssh-sc() {
  ssh-add -e /usr/lib64/opensc-pkcs11.so
  ssh-add -s /usr/lib64/opensc-pkcs11.so
}

# Overwrite SSH_AUTH_SOCK to use gpg-agent instead of ssh-agent
ssh-gpg() {
  gpg-agent -q
  export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
}

export TERMINAL='st'
export EDITOR=nvim
export NVM_DIR="$HOME/.nvm"

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$PATH:$HOME/.local/bin" ;;
esac

if [[ -t 0 ]] && GPG_TTY=$(tty); then
  export GPG_TTY
fi

[[ $- == *i* ]] || return 0

set -o vi
if [[ -r "$HOME/.inputrc" ]]; then
  bind -f "$HOME/.inputrc"
fi
bind '"jk":vi-movement-mode'
bind 'set bell-style visible'

if command -v gpgconf >/dev/null; then
  gpgconf --launch gpg-agent >/dev/null 2>&1 || :
fi

# User specific aliases and functions
alias battery="upower -i /org/freedesktop/UPower/devices/battery_BAT0"
alias config="git --git-dir=$HOME/.cfg --work-tree=$HOME"
alias suntime='~/.local/bin/sunwait -p 30.2672N 97.7431W'
alias xclip='xclip -selection "clipboard"'
alias docker=podman

if [[ -r "$HOME/.local/share/bash/custom-git-ps1.sh" ]]; then
  source "$HOME/.local/share/bash/custom-git-ps1.sh"
  git-ps1() {
    PS1='[\u@\h:\W $(__custom_git_ps1)]\$ '
  }
fi

un-git-ps1() {
  PS1='[\u@\h:\W ]\$ '
}
un-git-ps1
