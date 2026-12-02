# exports

SOURCE=${BASH_SOURCE[0]}
while [ -L "$SOURCE" ]; do # resolve $SOURCE until the file is no longer a symlink
  DIR=$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )
  SOURCE=$(readlink "$SOURCE")
  [[ $SOURCE != /* ]] && SOURCE=$DIR/$SOURCE # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
done
DIR=$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )
CONFIG_DIR="$(realpath "$DIR/..")"

export CONFIG_DIR
export PATH="$PATH:/usr/local/go/bin:$HOME/go/bin:/opt/nvim-linux64/bin:$HOME/.cargo/bin:$HOME/.scripts:$HOME/bin"
export EDITOR=nvim
export VISUAL=nvim
export BASH_ENV="$HOME/.bash_aliases"
export MANPAGER='nvim +Man!'
export GTK_THEME=Adwaita:dark
export ENABLE_LSP_TOOL=1

BASH_SECRETS_ENV="./bash_secrets.sh"

[ -a $BASH_SECRETS_ENV ] && . "$BASH_SECRETS_ENV"
