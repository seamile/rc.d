export GREP_COLORS='mt=1;31'
export LC_ALL="zh_CN.UTF-8"

[[ ! ":${PATH}:" =~ "/usr/local/sbin" ]] && export PATH="/usr/local/sbin:$PATH"
[[ ! ":${PATH}:" =~ "$HOME/.local/bin" ]] && export PATH="$HOME/.local/bin:$PATH"
[[ ! ":${PATH}:" =~ "$HOME/.local/utils" ]] && export PATH="$HOME/.local/utils:$PATH"

# Custom alias
alias l='ls -ClhoF'
alias li='ls -Clhoi'
alias ll='ls -ClhF'
alias la='ls -A'
alias lla='ls -ClhFA'
alias rm='rm -v'
alias cp='cp -nv'
alias mv='mv -nv'
alias ln='ln -v'
alias cls='clear'
alias rs="rsync -crvzptHP --exclude='.[A-Za-z0-9._-]*' --exclude={__pycache__,'*.pyc'}"
alias grep="grep -I --color=auto --exclude-dir='.[A-Za-z0-9._-]*' --exclude-dir=node_modules --exclude-dir=.venv"
alias psgrep='pscm|grep -v grep|grep'
alias tree='tree -N -C --dirsfirst -I "__pycache__|*.pyc|*.pyo|node_modules|dist|build|target|vendor"'
alias less='bat -n --tabs=4 --theme=OneHalfDark'
alias vv='vim -M'  # 使用 vim 的只读模式浏览文件
alias aria='aria2c -c -x 16 --file-allocation=none'
alias axel='axel -n 30'
alias myip='curl -Ls http://seamile.cn/myip'
alias ping='pingx -S -i 0.1 -c 30'
alias sping='/sbin/ping -i 0.05'
alias ip4="ifconfig | grep -w inet | awk '{print \$2}'| sort"
alias ip6="ifconfig | grep -w inet6 | awk '{print \$2}'| sort"
alias tailf='tail -F'
alias tm='tmux attach || tmux'
alias yz='yazi'
alias yt='yt-dlp --extractor-args "youtube:player_client=android" --js-runtimes node'

# macOS alias
if [ `uname` = "Darwin" ]; then
    export HOMEBREW_NO_AUTO_UPDATE=true  # disable homebrew auto update
    # export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/brew.git"
    # export HOMEBREW_CORE_GIT_REMOTE="https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/homebrew-core.git"
    export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles"
    export HOMEBREW_NO_INSTALL_CLEANUP=1
    alias showfiles="defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder"
    alias hidefiles="defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder"
    alias lock="sudo chflags schg"
    alias unlock="sudo chflags noschg"
fi

# Python alias
alias py='python'
alias ipy='ipython'
alias httpserver='python -m http.server'
alias pip-search='pip_search'
alias rmpyc='find . | grep -wE "py[co]|__pycache__" | xargs rm -rvf'
alias pygrep='grep --include="*.py"'
alias pip='uv pip'
alias venv='uv venv'
alias upy='uv python'
alias ut='uv tool'

# Git alias
alias gad='git add'
alias gst='git status -sb'
alias gdf='git difftool'
alias ggdf='git difftool --gui'
alias gls='git ls --max-count=10'
alias glg='git log --stat --graph --max-count=10'
alias gpl='git pull'
alias gci='git commit'
alias gco='git checkout'
alias gsw='git switch'
alias gwt='git worktree'
alias gmg='git merge --no-commit --squash'

# brew
if has_cmd brew; then
    # BREWHOME=`brew --prefix`
    BREWHOME="/usr/local"
    export LDFLAGS="-L$BREWHOME/lib"
    export CPPFLAGS="-I$BREWHOME/include"
    export PKG_CONFIG_PATH="$BREWHOME/lib/pkgconfig"
fi

# LLVM env
if [ -d "/usr/local/opt/llvm@21" ]; then
    export CMAKE_PREFIX_PATH="/usr/local/opt/llvm@21"
    export PATH="$PATH:$CMAKE_PREFIX_PATH/bin"
    function setup_llvm_env {
        export LDFLAGS="-L$CMAKE_PREFIX_PATH/lib ${LDFLAGS:-}"
        export CPPFLAGS="-I$CMAKE_PREFIX_PATH/include ${CPPFLAGS:-}"
    }
fi

# Rust env
if [[ -d $HOME/.cargo  && ! ":${PATH}:" =~ "$HOME/.cargo/bin" ]]; then
    export PATH="$HOME/.cargo/bin:$PATH"
    if [[ -x ~/.cargo/bin/sccache ]]; then
        export RUSTC_WRAPPER=~/.cargo/bin/sccache
    fi
fi

# Golang env
if has_cmd go; then
    export GOPATH="$HOME/src/Golang"
    export PATH="$GOPATH/bin:$PATH"
    export GOPROXY="https://goproxy.cn"
fi

# Flutter
if has_cmd flutter; then
    # Flutter src dir
    export FLUTTER_ROOT="$HOME/.local/flutter"
    export FLUTTER_SRC="$FLUTTER_ROOT/packages/flutter/lib/src"
    # Flutter CN mirror
    export PUB_HOSTED_URL='https://pub.flutter-io.cn'
    export FLUTTER_STORAGE_BASE_URL='https://storage.flutter-io.cn'
fi

# Podman
if has_cmd podman; then
    alias docker="podman"
    alias docker-compose="podman-compose"
    export PODMAN_COMPOSE_WARNING_LOGS=false
fi

# Nvm
if [ -d $HOME/.nvm ]; then
    export NVM_DIR="$HOME/.nvm"
    # [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
    # [ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"
fi

# Bun
if [ -d $HOME/.bun/bin ]; then
    # bun
    export BUN_INSTALL="$HOME/.bun"
    export PATH="$BUN_INSTALL/bin:$PATH"
    # bun completions
    [[ "$0" == *zsh && -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
fi

# openspec
if [[ "$0" == *zsh ]] && has_cmd openspec; then
    fpath=("$HOME/.oh-my-zsh/custom/completions" $fpath)
    autoload -Uz compinit
    compinit
fi

# SoftClear for Ghostty
if [[ $0 == *zsh && "$TERM_PROGRAM" == "ghostty" ]]; then
    soft_clear() {
        printf '\n%.0s' {1..$LINES}  # 把内容推出视野
        printf '\033[H'               # 光标回左上角（不清屏）
        zle reset-prompt              # 重绘提示符
    }
    zle -N soft_clear
    bindkey '^L' soft_clear
fi
