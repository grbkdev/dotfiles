# dev
export JAVA_HOME=$(/usr/libexec/java_home -v 25)
[ -d $HOME/.cargo ] && source $HOME/.cargo/env
export AWS_EC2_METADATA_DISABLED=true
export TERRAFORM_BINARY_NAME=tofu

# tf
autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C $HOMEBREW_PREFIX/bin/tofu tofu

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# ca-certificates
export REQUESTS_CA_BUNDLE=$HOMEBREW_PREFIX/etc/ca-certificates/cert.pem
export SSL_CERT_FILE=$HOMEBREW_PREFIX/etc/ca-certificates/cert.pem
export SSL_CERT_DIR=$HOMEBREW_PREFIX/etc/ca-certificates
