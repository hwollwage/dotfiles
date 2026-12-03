#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# SSH AGENT
if [ -z "$SSH_AUTH_SOCK" ]; then
  eval "$(ssh-agent -s)" >/dev/null
  ssh-add ~/.ssh/hwollwage >/dev/null 2>&1
  ssh-add ~/.ssh/hwollwage-gitlab >/dev/null 2>&1
fi

# ENABLE BASH COMPLETION
if [[ -r /usr/share/bash-completion/bash_completion ]]; then
  . /usr/share/bash-completion/bash_completion
fi

# ALIASES
alias ls='ls --color=auto'
alias ls='lsd'
alias grep='grep --color=auto'
alias esp='source ~/.config/esp/export-esp.sh'
alias fetch='hyfetch'
alias h='history'
alias adog='git log --all --decorate --oneline --graph'
alias open='xdg-open'
alias srcbash='source ~/.bashrc'
alias src='source'
alias ex='exit'
alias exi='exit'
alias sht='systemctl poweroff'
alias rbt='reboot'
alias CD='cd'
alias LS='ls'
alias rst='reset'
alias RST='reset'
alias cls='clear'
alias logout='hyprctl dispatch exit'
alias ..='cd ..'
alias ...='cd ../../'
alias ....='cd ../../../'
PS1='[\u@\h \W]\$ '

# EVAL
eval "$(starship init bash)"
eval "$(fzf --bash)"

# DISABLE TERMINAL BELL
bind 'set bell-style none'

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
export LIBCLANG_PATH="/home/edelweiss/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-20.1.1_20250829/esp-clang/lib"
export PATH="/home/edelweiss/.rustup/toolchains/esp/xtensa-esp-elf/esp-15.2.0_20250920/xtensa-esp-elf/bin:$PATH"
export PATH=$PATH:/home/edelweiss/.spicetify
export PATH=$PATH:~/.spicetify
