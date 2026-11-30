export AURUM_IS_DEV_ENV='true'
export AURUM_ROOT_DIR="$HOME/dev/aurum"

export BOILERMAKER_DEV='true'

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

export PATH=$PATH:$HOME/.lena/bin

export ST_ROOT_DIR="$HOME/dev/st"
export ST_MAVEN_DIR="$HOME/.m2"
export ST_DATA_DIR="$ST_ROOT_DIR/__data__"
export ST_TIER="local"
export ST_CLUSTER="local"
export ST_NODE_ROLE="local"
export ST_CLI_VERSION="v2"
export ST_CLI_LOGO_FORMAT="small"
export ST_CLI_LOGO_COLOR='BOLD'
export ST_CLI_CMD_COLOR='BOLD'
export ST_CLI_DOCS_DIR="${ST_ROOT_DIR}/st-docs/rtfm"
export ST_ROOT_DEVOPS_DIR="$HOME/dev/st-devops"
export ST_TESTS_AUTO_CLEAR_SCREEN=true
export ST_PICKAXE_ENABLE_UNSAFE_EXPERIMENTAL_TECTONIC_FEATURES=true

export PATH=$PATH:$ST_ROOT_DIR/.st-bin

if [ -n "$ZSH_VERSION" ]; then
  ST_DATA_COMPLETE_PATH_ZSH="$ST_ROOT_DIR/st-bin/st-data/completion-zsh.sh"
  if [ -f "$ST_DATA_COMPLETE_PATH_ZSH" ]; then
    COMP_DIR="$HOME/.zsh/completions"
    ZSH_PATH="$COMP_DIR/_st-data"
    if [ ! -L "$ZSH_PATH" ]; then
      mkdir -p "$COMP_DIR"
      ln -sf "$ST_DATA_COMPLETE_PATH_ZSH" "$ZSH_PATH"
    fi
    typeset -U fpath
    fpath=("$COMP_DIR" $fpath)
    autoload -Uz compinit && compinit
  fi
elif [ -n "$BASH_VERSION" ]; then
  ST_DATA_COMPLETE_PATH_BASH="$ST_ROOT_DIR/st-bin/st-data/completion-bash.sh"
  if [ -f "$ST_DATA_COMPLETE_PATH_BASH" ]; then
    source "$ST_DATA_COMPLETE_PATH_BASH"
  fi
fi

LENA_COMPLETION="$HOME/.lena/completion.sh"
if [ -f "$LENA_COMPLETION" ]; then
  source "$LENA_COMPLETION"
fi

OPENROUTER_CONFIG="$HOME/.config/openrouter.sh"
if [ -f "$OPENROUTER_CONFIG" ]; then
  source "$OPENROUTER_CONFIG"
fi

