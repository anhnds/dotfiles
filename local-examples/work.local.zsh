# Mẫu ~/.config/zsh/local.zsh cho máy CÔNG TY (file thật gitignored, không commit).
#   cp local-examples/work.local.zsh zsh/.config/zsh/local.zsh   # rồi sửa giá trị
# Được .zshrc source cùng các module khác (chỉ shell tương tác).
# Biến cần cho cả script/IDE thì đưa vào secret cache (secrets-env) thay vì đây.

export GITLAB_HOST=gitlab.example.com             # host GitLab nội bộ (glab)
export DOCKER_VOLUMES_DIR="$HOME/Documents/works/docker-volumes"

# `brew install` trên máy này: gói mới ghi vào Brewfile.local (không lẫn vào Brewfile chung)
export DOTFILES_BREWFILE=Brewfile.local

# CLI nội bộ công ty (ví dụ, đổi thành thư mục thật)
path=("$HOME/.company-cli/bin"(N-/) $path)

# Gói trong Brewfile chung mà máy này KHÔNG cài qua brew (brew bundle / install.sh bỏ qua):
#   pnpm, bun: đã cài bản standalone (~/Library/pnpm, ~/.bun), tự update, pnpm còn quản lý node
#   colemak-dh: layout đã cài tay trong ~/Library/Keyboard Layouts
#   claude: không dùng Claude desktop ở máy này
export HOMEBREW_BUNDLE_BREW_SKIP="pnpm oven-sh/bun/bun"
export HOMEBREW_BUNDLE_CASK_SKIP="claude colemak-dh"
export HOMEBREW_BUNDLE_TAP_SKIP="oven-sh/bun"
