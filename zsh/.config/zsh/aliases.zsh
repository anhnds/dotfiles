# Aliases

alias nodejs="node"
[[ -z "$CLAUDECODE" ]] && alias ls='eza --icons=always'   # Claude Code dùng ls gốc (không icon)
[[ -z "$CLAUDECODE" ]] && alias ll='eza -la --icons=always'
alias vi='nvim'
alias sed=gsed
alias tree='tree -L 5'

# Sửa nhanh config
alias dotfiles='cd ~/workspace/dotfiles'
alias zshcf='nvim ~/.zshrc'
alias zshexec='exec zsh'                     # mở shell sạch thay vì source lại
alias nvimcf='nvim ~/.config/nvim'
alias rexcf='nvim ~/.config/rex/init.lua'

alias crg="yes | code-review-graph install --platform antigravity --platform claude-code && code-review-graph build"
alias claude="claude --dangerously-skip-permissions"
alias agy="agy --dangerously-skip-permissions"
