export BAT_THEME="Catppuccin Mocha"
export EDITOR="micro"
export MICRO_TRUECOLOR=1
XDEB_PKGROOT=${HOME}/.config/xdeb

#   XBPS
alias add="sudo xbps-install -Sy"
alias clean="sudo xbps-remove -oO"
alias del="sudo xbps-remove -R"
alias info="xbps-query -R"
alias list="xbps-query -m > $HOME/Notes/list"
alias mun="xbps-install -Mun"
alias search="xbps-query -Rs"
alias update="sudo xbps-install -Syu"

#   UTILS
alias batz="bat $HOME/.zshrc"
alias bdl="$HOME/.scripts/brave-release && cd $HOME/Téléchargements/"
alias c="clear"
alias cdc="yazi $HOME/.config/"
alias cds="yazi $HOME/.scripts/"
alias cdt="cd $HOME/Téléchargements"
alias class="xprop | grep WM_CLASS"
alias drs="sudo micro /usr/share/wayland-sessions/mango.desktop"
alias ff="fastfetch"
alias fm="yazi"
alias ls="eza --icons --group-directories-first"
alias pfc="$HOME/.scripts/papirus-folders -C"
alias rm="trash -v"
alias svl="ls /var/service"
alias theme="$HOME/.scripts/theme"
alias vkp="sudo vkpurge rm all"
alias vmon="$HOME/.scripts/libvirt-activation"
alias vmoff="$HOME/.scripts/libvirt-desactivation"
alias window="mmsg get all-clients | jq ."
alias wipe="cliphist wipe && rm -r $HOME/.cache/cliphist/db"
alias zshrc="micro $HOME/.zshrc && source $HOME/.zshrc"

#   FLATPAK
alias fpi="flatpak install"
alias fpd="flatpak uninstall --delete-data"
alias fpl="flatpak list"
alias fpm="flatpak mask"
alias fpo="flatpak uninstall --unused"
alias fps="flatpak search"
alias fpu="flatpak update"

## History file for zsh
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS

bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word 
bindkey '^[[1;5D' backward-word   
  
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh   

eval "$(starship init zsh)"
