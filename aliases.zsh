alias claude="/Users/shanewalker/.claude/local/claude"
alias p='pnpm'
alias gpsu='git push --set-upstream origin $(git branch --show-current)'
alias ghv='gh repo view --web'
alias weather="curl wttr.in"
alias scripts="jq '.scripts' package.json"
alias nzc='rm -rf ~/.zephyr'
alias oc='opencode'
alias ls="eza --icons=always"
alias ~='cd ~'
alias c='cursor'
mkcd () {
  mkdir -p "$1" && cd "$1"
}