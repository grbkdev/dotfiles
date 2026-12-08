# brew
eval $(/opt/homebrew/bin/brew shellenv)

# p10k
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# zsh plugins
source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# zsh completions
FPATH="$HOMEBREW_PREFIX/share/zsh/site-functions:${FPATH}"
autoload -Uz compinit
compinit

# p10k theme
source $HOMEBREW_PREFIX/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# zoxide
eval "$(zoxide init zsh)"

# ulimit
ulimit -n 4096

# env 
export EDITOR=nvim

# path
export PATH=$HOMEBREW_PREFIX/opt/openssl/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/node@26/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/python@3.15/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/python@3.15/libexec/bin:$PATH
export PATH=$HOME/.local/bin:$PATH

# aliases
[ -f $HOME/.aliases ] && source $HOME/.aliases

# *.zsh
[ -f $HOME/.history.zsh ] && source $HOME/.history.zsh
[ -f $HOME/.bindings.zsh ] && source $HOME/.bindings.zsh
[ -f $HOME/.dev.zsh ] && source $HOME/.dev.zsh
[ -f $HOME/.fmr.zsh ] && source $HOME/.fmr.zsh

