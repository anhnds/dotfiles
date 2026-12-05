# ~/.zshrc  (symlink -> dotfiles/zsh/.zshrc)
# Interactive shell: oh-my-zsh, alias, function, keybind, plugin.
# Biến môi trường + PATH nằm ở ~/.zprofile.

typeset -U path PATH

# ---------- oh-my-zsh ----------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
DISABLE_AUTO_TITLE="true"
# fzf-tab (Tab gợi ý bằng fzf): clone vào $ZSH_CUSTOM/plugins bởi install.sh.
# Phải nạp sau compinit (oh-my-zsh lo) và trước zsh-autosuggestions (ở cuối file).
plugins=(git vi-mode fzf-tab)
source $ZSH/oh-my-zsh.sh

# fzf-tab: hiện tên nhóm, preview thư mục khi cd, < > để chuyển nhóm gợi ý
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --icons=always --color=always $realpath'
zstyle ':fzf-tab:*' switch-group '<' '>'

# ---------- Modules: ~/.config/zsh/*.zsh ----------
# tools.zsh, aliases.zsh, functions.zsh, local.zsh (gitignored, secrets/máy riêng)
for f in ~/.config/zsh/*.zsh(N); do source "$f"; done
unset f

# ---------- Plugins (phải ở cuối file) ----------
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
