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
#     Trừ dòng có `if ADMIN` / `unless ADMIN` (chỉ cảnh báo, vì máy kia vẫn cần).
# Không tự commit: xem `git diff` rồi commit `brew: ...`. Gói chỉ dùng 1 máy thì dời sang Brewfile.local.
brew() {
  command brew "$@" || return
  # `command grep`: bỏ qua alias/hàm grep của shell (Claude Code thay grep bằng ugrep, khớp thiếu dòng
  # -> gói đã có bị coi là mới và bị thêm trùng vào Brewfile)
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
  have=("${(@f)$(cat "${files[@]}" | command grep -oE "$key" | sort -u)}")
  now=("${(@f)$(command grep -oE "$key" "$dump" | sort -u)}")

  local k line added=0 removed=0 f
  for k in "${now[@]}"; do
    [[ -z $k || ${have[(Ie)$k]} -gt 0 ]] && continue
    line=$(command grep -m1 -F "$k" "$dump")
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
          local guarded=0
          for f in "${files[@]}"; do
            # Dòng `... if ADMIN` / `unless ADMIN`: máy khác vẫn cần -> không tự xoá, chỉ cảnh báo
            if command grep -F "$k" "$f" | command grep -qE '(if|unless) ADMIN'; then
              guarded=1; continue
            fi
            command grep -qF "$k" "$f" && { command grep -vF "$k" "$f" > "$f.tmp" && mv "$f.tmp" "$f"; }
          done
          if (( guarded )); then
            print "  ! $k: giữ trong ${f:t} vì có điều kiện ADMIN (máy khác cần). Bỏ hẳn thì tự xoá dòng đó."
          else
            print "  - $k"; (( removed++ ))
          fi
        done
      done ;;
  esac
  rm -f "$dump"
  (( added + removed )) && echo "→ Brewfile đã cập nhật (cd $dir && git diff)"
  return 0
}

# asroot: chạy lệnh bằng quyền root qua HỘP THOẠI xác thực của macOS (nhập tên + mật khẩu admin).
# Dùng thay `sudo` trên máy mà tài khoản hiện tại không phải admin (sudo sẽ từ chối).
#   asroot installer -pkg ~/Downloads/x.pkg -target /
#   asroot-cask font-sf-mono      # cask dạng .pkg mà brew cần sudo
# Lưu ý: chạy dưới root với môi trường tối giản (PATH mặc định), không dùng cho `brew`.
asroot() {
  (( $# )) || { echo "dùng: asroot <lệnh> [tham số...]" >&2; return 2; }
  if [[ ${1:t} == brew ]]; then
    echo "asroot: Homebrew không chạy dưới root. Cask cần quyền admin: asroot-cask ${@[-1]}" >&2
    return 2
  fi
  local cmd="${(j: :)${(q)@}}"
  local prompt="Terminal cần quyền quản trị để chạy: ${cmd:0:80}"
  /usr/bin/osascript - "$cmd" "$prompt" <<'OSA'
on run argv
  do shell script (item 1 of argv) with prompt (item 2 of argv) with administrator privileges without altering line endings
end run
OSA
}

# asroot-cask: tải cask (brew, không cần quyền) rồi cài file .pkg của nó (kể cả .pkg nằm trong .dmg) qua asroot.
# Brew vẫn không ghi nhận là "đã cài" -> thêm cask vào HOMEBREW_BUNDLE_CASK_SKIP trong local.zsh.
asroot-cask() {
  local c=${1:?dùng: asroot-cask <tên-cask>} f mnt="" pkg rc
  command brew fetch --cask "$c" >/dev/null || return
  f=$(command brew --cache --cask "$c") || return
  case $f in
    *.pkg) pkg=$f ;;
    *.dmg)
      mnt=$(mktemp -d) || return
      hdiutil attach -nobrowse -readonly -mountpoint "$mnt" "$f" >/dev/null 2>&1 || { rmdir "$mnt"; return 1; }
      pkg=$(find "$mnt" -maxdepth 2 -name '*.pkg' | head -1) ;;
    *) echo "asroot-cask: $c không phải .pkg/.dmg ($f). Font/keyboard layout: viết Casks/$c-user.rb (README: Máy không phải admin)" >&2; return 1 ;;
  esac
  if [[ -z $pkg ]]; then echo "asroot-cask: không thấy .pkg trong $f" >&2; rc=1
  else echo "Cài $pkg:t ..."; asroot /usr/sbin/installer -pkg "$pkg" -target /; rc=$?
  fi
  [[ -n $mnt ]] && { hdiutil detach -quiet "$mnt"; rmdir "$mnt" 2>/dev/null; }
  return $rc
}
