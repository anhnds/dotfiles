# Functions (thay cho alias phức tạp, khỏi phải escape)

_fzf_preview='bat --style=numbers --color=always --line-range :50 {}'

# ff: chọn file trong thư mục hiện tại rồi mở bằng nvim
ff() {
  local f
  f=$(fd --type f --hidden --exclude .git . | fzf --preview "$_fzf_preview") && nvim "$f"
}

# to: chọn thư mục con rồi cd vào
to() {
  local d
  d=$(fd --type d --hidden --exclude .git . | fzf) && cd "$d"
}

# gff / gto: như trên nhưng tìm trong toàn bộ $HOME
gff() {
  local f
  f=$(fd --type f --hidden --exclude .git . ~ | fzf --preview "$_fzf_preview") && nvim "$f"
}

gto() {
  local d
  d=$(fd --type d --hidden --exclude .git . ~ | fzf) && cd "$d"
}

# brew: sau khi cài/gỡ gói, đồng bộ Brewfile trong dotfiles mà KHÔNG ghi đè cả file.
#   - Gói mới (chưa có trong Brewfile lẫn Brewfile.local) -> thêm vào $DOTFILES_BREWFILE
#     (mặc định Brewfile = dùng chung; máy công ty đặt Brewfile.local trong local.zsh).
#   - `brew uninstall X` / `brew untap X` -> xoá dòng của X ở cả hai file (gói của máy khác không bị đụng).
# Không tự commit: xem `git diff` rồi commit `brew: ...`. Gói chỉ dùng 1 máy thì dời sang Brewfile.local.
brew() {
  command brew "$@" || return
  case "$1" in
    install|uninstall|remove|rm|reinstall|tap|untap) ;;
    *) return 0 ;;
  esac
  local dir="${DOTFILES:-$HOME/workspace/dotfiles}"
  local target="$dir/${DOTFILES_BREWFILE:-Brewfile}"
  local -a files=("$dir/Brewfile")
  [[ -f $dir/Brewfile.local ]] && files+=("$dir/Brewfile.local")
  [[ -f $target ]] || : > "$target"
  local dump; dump=$(mktemp) || return
  command brew bundle dump --force --file="$dump" >/dev/null || { rm -f "$dump"; return 1; }

  # Khoá so sánh: 'loại "tên"' (bỏ option như trusted: true)
  local key='^(tap|brew|cask|vscode|npm|mas|cargo|go|uv|whalebrew) "[^"]+"'
  local -a have now
  have=("${(@f)$(cat "${files[@]}" | grep -oE "$key" | sort -u)}")
  now=("${(@f)$(grep -oE "$key" "$dump" | sort -u)}")

  local k line added=0 removed=0 f
  for k in "${now[@]}"; do
    [[ -z $k || ${have[(Ie)$k]} -gt 0 ]] && continue
    line=$(grep -m1 -F "$k" "$dump")
    print -r -- "$line" >> "$target"; print "  + $line  → ${target:t}"; (( added++ ))
  done
  # Chỉ xoá gói được gỡ trong CHÍNH lệnh này (gói của máy khác không cài ở đây thì giữ nguyên)
  case "$1" in
    uninstall|remove|rm|untap)
      local a
      for a in "${@:2}"; do
        [[ $a == -* ]] && continue
        for k in "${have[@]}"; do
          [[ $k =~ "^(tap|brew|cask) \"([^\"]*/)?${a:t}\"$" ]] || continue
          [[ ${now[(Ie)$k]} -gt 0 ]] && continue
          for f in "${files[@]}"; do
            grep -qF "$k" "$f" && { grep -vF "$k" "$f" > "$f.tmp" && mv "$f.tmp" "$f"; }
          done
          print "  - $k"; (( removed++ ))
        done
      done ;;
  esac
  rm -f "$dump"
  (( added + removed )) && echo "→ Brewfile đã cập nhật (cd $dir && git diff)"
  return 0
}
