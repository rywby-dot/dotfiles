function f() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

if [[ "$1" == "start-yazi" ]]; then
    shift
    f
fi

# Environment
# Java
export JAVA_HOME="/usr/lib/jvm/java-17-openjdk"
export PATH="$JAVA_HOME/bin:$PATH"

# Android SDK
export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
export PATH="$ANDROID_HOME/emulator:$PATH"
export PATH="$PATH:$ANDROID_HOME/platform-tools"

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
export EDITOR=nvim
export VISUAL=nvim
export BROWSER=helium
export TERMINAL=kitty

HISTFILE=~/.histfile
HISTSIZE=50000
SAVEHIST=50000

setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY
setopt autocd

KEYTIMEOUT=1
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/rywby/.zshrc'

autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search
autoload -Uz edit-command-line
autoload -Uz compinit

compinit

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
zle -N edit-command-line

bindkey -M viins '^[[A' up-line-or-beginning-search
bindkey -M viins '^[[B' down-line-or-beginning-search
bindkey -M viins '^[OA' up-line-or-beginning-search
bindkey -M viins '^[OB' down-line-or-beginning-search

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

vi() { nvim "$HOME/.config/$1" }
chc() { chmod +x "$HOME/.config/$1" }
mcd() { command mkdir -p "$1" && cd "$1" || return }

gclo() {
    cd ~/builds &&
    git clone "$1" &&
    cd "$(basename "$1" .git)"
}

ggph() {
    local msg
    vared -p "Commit message: " -c msg
    [[ -n "$msg" ]] || {
        echo "Empty commit message"
        return 1
    }
    git add . && git commit -m "$msg" && git push
}

# Fuzzy finder
source <(fzf --zsh)

# Smart navigation
eval "$(zoxide init zsh)"

compdef '_files -W $HOME/.config' vi chc
compdef _directories mcd

bindkey -v
# bindkey -M viins '^A' vi-cmd-mode
bindkey -M viins '^A' edit-command-line
# stty -ixon

alias v='nvim'
alias svi='sudo nvim'
alias cx='chmod +x'
alias cl='clear'
alias hi='history 300'
alias ins='sudo pacman -S'
alias inp='paru -S'
alias rem='sudo pacman -Rns'
alias rep='paru -Rns'
alias sea='pacman -Ss '
alias sep='paru -Ss'
alias sel='pacman -Qs '
alias remnon='pacman -Qdt'
alias usys='sudo pacman -Syu'
alias ff='fastfetch'
alias mnd='mkdir -p '
alias fre='flatpak remove'
alias fru='flatpak run'
alias c='codex'
alias cr='codex resume'
alias hg='history 1 | grep '
alias zsvi='nvim ~/.zshrc'
alias zpvi='nvim ~/.zprofile'
alias dcdc='~/.config/rywbyshell/deadcellsstop.sh & ~/Documents/Games/DeadCells/game/deadcells.sh; setopt HUP; unsetopt CHECK_JOBS; exit'
alias grao='git remote add origin'
alias grso='git remote set-url origin'

# Git plugin
git_current_branch() {
    git branch --show-current
}
source ~/.local/share/zsh/plugins/omz-git/git.plugin.zsh

# Plugins
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Promt
eval "$(starship init zsh)"

# opencode
export PATH=/home/rywby/.opencode/bin:$PATH
