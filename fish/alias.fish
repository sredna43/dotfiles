# edit fish config
alias nc='nvim ~/.config/fish/'
alias ec=nc
alias rc='source ~/.config/fish/config.fish'

# neovi(m/de)
alias n=nvim
alias nn=n
alias nv=n
alias neo=neovide

# git
alias lg=lazygit
abbr -a gco git checkout
abbr -a gb git branch

# better ls
alias l='ls -l'
alias ll=l
alias la='ls -la'


# easy install
abbr -a i sudo pacman -S
