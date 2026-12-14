# shellcheck shell=bash
# Ümit'in bash aliasları. install.sh bunu ~/.bash_aliases olarak kurar.
alias up='sudo apt update && sudo apt full-upgrade -y && sudo apt autoremove --purge -y && sudo apt autoclean'
alias ll='ls -l'
alias la='ls -A'
alias reload='source ~/.bashrc'
alias cls='clear && fastfetch'
alias rcc='reload && cls'
