# brew
eval $(/opt/homebrew/bin/brew shellenv)

# p10k
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# zsh plugins
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# zsh completions
FPATH="$(brew --prefix)/share/zsh/site-functions:${FPATH}"
autoload -Uz compinit
compinit

# p10k
source $(brew --prefix)/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# ulimit
ulimit -n 4096

# history
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# bindings
bindkey "^[[A" history-search-backward
bindkey "^[[B" history-search-forward
bindkey '^[^?' vi-backward-kill-word
bindkey "^[f" vi-forward-word
bindkey "^[b" vi-backward-word

# zoxide
eval "$(zoxide init zsh)"

# path
export PATH=$HOMEBREW_PREFIX/opt/openssl/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/node@26/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/python@3.15/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/python@3.15/libexec/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/postgresql@17/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/openjdk@25/bin:$PATH
export PATH=$HOME/.go/bin:$PATH
export PATH=$HOME/.local/bin:$PATH

# dev
export JAVA_HOME=$(/usr/libexec/java_home -v 25)
[ -d $HOME/.cargo ] && source $HOME/.cargo/env
export GOPATH=$HOME/.go
export AWS_EC2_METADATA_DISABLED=true
export TERRAFORM_BINARY_NAME=tofu

# editor
export EDITOR=nvim

# aliases
[ -f $HOME/.aliases ] && source $HOME/.aliases

# proxy
[ -f $HOME/.proxy ] && source $HOME/.proxy

# tf
autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/tofu tofu
