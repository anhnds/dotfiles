# Khởi tạo tool cho shell tương tác (completion, keybind, hook).

# fzf: Ctrl-T, Ctrl-R, Alt-C
eval "$(fzf --zsh)"
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
# Ctrl-t / Ctrl-x Ctrl-f: preview file bằng bat, thư mục bằng eza
export FZF_CTRL_T_OPTS="--preview '[[ -d {} ]] && eza --tree --level=2 --icons=always {} || bat --style=numbers --color=always --line-range :50 {}'"
# Ctrl-x Ctrl-f: như Ctrl-t (dùng khi Tab không gợi ý file, vd `bunx serve`)
bindkey '^x^f' fzf-file-widget

# bun completion
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# gcloud completion (nếu đã cài gcloud-cli)
[ -f "$HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc" ] && . "$HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc"

# x-cmd (nếu đã cài)
[ -f "$HOME/.x-cmd.root/X" ] && . "$HOME/.x-cmd.root/X"

# autojump (j <dir>)
[ -f "$HOMEBREW_PREFIX/etc/profile.d/autojump.sh" ] && . "$HOMEBREW_PREFIX/etc/profile.d/autojump.sh"

# Ctrl-x Ctrl-e: sửa dòng lệnh bằng nvim
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line
bindkey -M vicmd '^x^e' edit-command-line
