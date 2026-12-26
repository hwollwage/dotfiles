#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# SSH AGENT
if ! pgrep -u "$USER" ssh-agent >/dev/null; then
  ssh-agent -t 8h >"$XDG_RUNTIME_DIR/ssh-agent.env"
fi

if [[ -z "$SSH_AUTH_SOCK" && -f "$XDG_RUNTIME_DIR/ssh-agent.env" ]]; then
  # shellcheck source=/dev/null
  source "$XDG_RUNTIME_DIR/ssh-agent.env" >/dev/null
  ssh-add -q ~/.ssh/hwollwage ~/.ssh/hwollwage-gitlab 2>/dev/null
fi

# ENABLE BASH COMPLETION
if [[ -r /usr/share/bash-completion/bash_completion ]]; then
  . /usr/share/bash-completion/bash_completion
else
  echo "bash-completion not installed: sudo pacman -S bash-completion"
fi

# ALIASES
if command -v lsd >/dev/null 2>&1; then
  alias ls='lsd'
else
  alias ls='ls --color=auto'
fi

alias grep='grep --color=auto'
alias esp='source ~/.config/esp/export-esp.sh'
alias fetch='hyfetch'
alias h='history'
alias adog='git log --all --decorate --oneline --graph'
alias open='xdg-open'
alias srcbash='source ~/.bashrc'
alias ex='exit'
alias exi='exit'
alias CD='cd'
alias LS='ls'
alias reboot='systemctl reboot'
alias poweroff='systemctl poweroff'
alias logout='hyprctl dispatch exit'
alias rst='reset'
alias RST='reset'
alias ..='cd ..'
alias ...='cd ../../'
alias ....='cd ../../../'
alias .....='cd ../../../'
# PS1='[\u@\h \W]\$ '

# EVAL
eval "$(starship init bash)"
eval "$(fzf --bash)"

# DISABLE TERMINAL BELL
bind 'set bell-style none'

export EDITOR=vim
export VISUAL=vim
export LS_COLORS="$LS_COLORS:di=01;38;2;91;206;250:fi=00;38;2;255;255;255"
export HISTTIMEFORMAT="%d %b %H:%M  "
export HISTSIZE=-1
export HISTFILESIZE=-1
export HISTCONTROL=ignoreboth

export PATH="$PATH:$HOME/.config/composer/vendor/bin"
export PATH="$PATH:$HOME/.pub-cache/bin"
export PATH="$PATH:$HOME/fvm/default/bin"
export PATH="$PATH:$HOME/.platformio/penv/bin"
export PATH="$PATH:$HOME/.cargo/bin"
export LIBCLANG_PATH="/home/oaklynn/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-20.1.1_20250829/esp-clang/lib"
export PATH="/home/oaklynn/.rustup/toolchains/esp/xtensa-esp-elf/esp-15.2.0_20250920/xtensa-esp-elf/bin:$PATH"
export PATH=$PATH:/home/oaklynn/.spicetify
export PATH=$PATH:~/.spicetify

checkuser() {
  awk -F: '$3 >= 1000 && $1 != "nobody" {print $1 " -> " $3}' /etc/passwd
}
