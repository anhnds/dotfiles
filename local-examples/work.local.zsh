# Mẫu ~/.config/zsh/local.zsh cho máy CÔNG TY (file thật gitignored, không commit).
#   cp local-examples/work.local.zsh zsh/.config/zsh/local.zsh   # rồi sửa giá trị
# Được .zshrc source cùng các module khác (chỉ shell tương tác).
# Biến cần cho cả script/IDE thì đưa vào secret cache (secrets-env) thay vì đây.

export GITLAB_HOST=gitlab.example.com             # host GitLab nội bộ (glab)
export DOCKER_VOLUMES_DIR="$HOME/Documents/works/docker-volumes"

# `brew install` trên máy này: gói mới ghi vào Brewfile.local (không lẫn vào Brewfile chung)
export DOTFILES_BREWFILE=Brewfile.local

# CLI nội bộ công ty
path=("$HOME/.vitacode/bin"(N-/) $path)
