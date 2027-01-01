# zsh は ShellCheck の対象外で誤検知が出るため除外する (理由は .shellcheckrc)
# shellcheck disable=SC1090,SC1091,SC2034

# ========================================================================
# os
# ========================================================================
alias salias="source ~/.zshrc"
alias calias="code ~/.zshrc"
alias calias-local="code ~/.zshrc.local"

alias cdot="code ~/dotfiles"

alias cdu="cd ~/Desktop"
alias cdd="cd ~/dotfiles"


# ========================================================================
# history
# ========================================================================
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt share_history # 複数ターミナル間で履歴を共有
setopt hist_ignore_all_dups # 重複するコマンドは履歴に追加しない
setopt hist_ignore_space # スペースで始まるコマンドは履歴に追加しない
setopt hist_reduce_blanks # 履歴に保存するとき余分なスペースを削除

alias history='history -500'


# =================================================================
# zsh plugins
# =================================================================
# コマンドのシンタックスハイライト
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# 過去のコマンド履歴から自動補完候補を表示
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"


# =================================================================
# starship
# =================================================================
eval "$(starship init zsh)"
alias set_starship="code ~/.config/starship.toml"


# =================================================================
# fzf
# =================================================================
# fzfのデフォルト設定
export FZF_DEFAULT_OPTS='--height 40% --reverse --border'

# fzfのキーバインドと補完機能を有効化
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh


# =================================================================
# ghq + fzf
# =================================================================
# ghq で管理しているリポジトリに移動する
function g() {
  local repo
  repo=$(ghq list | fzf --preview "ls -la $(ghq root)/{}")
  if [ -n "$repo" ]; then
    cd "$(ghq root)/$repo"
  fi
}

# github の remote repository の一覧を取得する
alias ghr="gh api --paginate /user/repos --jq '.[].full_name' | fzf"


# =================================================================
# git/gh/ghq
# =================================================================
# [git]
# general
alias gitcfu="git config --local user.name 'tamaco489'"
alias gitcfe="git config --local user.email '189016912+tamaco489@users.noreply.github.com'"

# tag
alias gittl="git tag -l --sort=-v:refname | head -n 3"

# commit
alias gitrph="git rev-parse HEAD"
alias gitrpsh="git rev-parse --short HEAD"

# log
alias glout="git log --oneline" # 一行表示
alias glgraph="git log --graph" # グラフで表示
alias glgraphdeco="git log --graph --oneline --decorate" # 詳細なグラフで表示
alias glnsts="git log --name-status" # 変更ファイルを表示

# [gh]
alias ghal="gh auth login"
alias ghpr="gh pr list"
alias ghprc="gh auth status"
alias ghauth="gh auth token"

# [ghq]
# ローカルのリポジトリを表示
alias ghql="ghq list -p"


# ========================================================================
# claude
# ========================================================================
alias claude-mine='code ~/.claude/CLAUDE.md'


# ========================================================================
# opencode
# ========================================================================
export PATH="$HOME/.opencode/bin:$PATH"
export OPENCODE_DISABLE_CLAUDE_CODE=1

# llama.cpp
# ローカル LLM のサーバーを起動する
function llama-qwen() {
  llama-server \
    --host 127.0.0.1 \
    --port 9931 \
    -hf unsloth/Qwen3.6-35B-A3B-GGUF:UD-IQ3_XXS \
    --alias qwen3.6-35b \
    --no-mmproj \
    -c 32768 \
    -np 1 \
    --jinja \
    --reasoning off \
    "$@"
}

# ローカル LLM のサーバーを止める (終わるまで最大 10 秒待つ)
function llama-stop() {
  if ! pkill -x llama-server; then
    echo "llama-server is not running"
    return 0
  fi
  for _ in {1..10}; do
    if ! pgrep -x llama-server > /dev/null; then
      echo "llama-server stopped"
      return 0
    fi
    sleep 1
  done
  echo "llama-server is still running"
  return 1
}


# ========================================================================
# docker
# ========================================================================
alias dspa="docker system prune -a"
alias dvpa="docker volume prune -a"


# ========================================================================
# markdown
# ========================================================================
alias md-lint="markdownlint-cli2"
alias md-lint-cnf="code ~/.markdownlint.yaml"


# ========================================================================
# language
# ========================================================================
# python
export PATH="/opt/homebrew/opt/python@3.12/libexec/bin:$PATH"


# ========================================================================
# asdf
# ========================================================================
. /opt/homebrew/opt/asdf/libexec/asdf.sh

# asdf golang - go install したバイナリの置き場所
# asdf の Go バージョンに依存しない固定パスにする
# バージョン連動にするとシェル起動時の値が焼き付き、別バージョンが有効な
# ディレクトリでツールを解決できなくなる (~/.local/bin は既に PATH 上にある)
export GOBIN="$HOME/.local/bin"


# ========================================================================
# local (git 管理外・シークレット)
# ========================================================================
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
