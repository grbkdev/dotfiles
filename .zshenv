# brew
eval $(/opt/homebrew/bin/brew shellenv)

# dev
export JAVA_HOME=$(/usr/libexec/java_home -v 21)
export GOPATH=$HOME/.go

# editor
export EDITOR=nvim

# path
export PATH=$HOMEBREW_PREFIX/opt/openssl/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/node@20/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/python@3.12/libexec/bin:$PATH
export PATH=$HOMEBREW_PREFIX/opt/go@1.23/bin:$PATH
export PATH=$HOME/.go/bin:$PATH
export PATH=$HOME/.local/bin:$PATH

# cargo
[ -d $HOME/.cargo ] && source $HOME/.cargo/env

# proxy
[ -f $HOME/.proxy ] && source $HOME/.proxy
