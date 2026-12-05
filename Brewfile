# Tài khoản admin? Không -> bỏ qua / thay bằng bản *-user các cask cần sudo (cùng Brewfile cho mọi máy).
#   cask "x" if ADMIN                              # chỉ máy admin (máy kia: asroot-cask x nếu cần)
#   cask "anhnds/dotfiles/x-user", trusted: true unless ADMIN # bản cài vào ~/Library cho máy không phải admin
# Giữ dạng `cask "..."` đầu dòng (không dùng a ? b : c) để hàm brew() trong functions.zsh vẫn nhận ra gói.
ADMIN = `/usr/bin/id -Gn`.split.include?("admin")

tap "anomalyco/tap"
tap "oven-sh/bun"
tap "ptrinh/viettelex"
# Cask riêng trong repo này (Casks/*-user.rb): bản cài vào ~/Library, không cần admin
tap "anhnds/dotfiles", "https://github.com/anhnds/dotfiles"
# Shell extension to jump to frequently used directories
brew "autojump"
# Clone of cat(1) with syntax highlighting and Git integration
brew "bat"
# Modern, maintained replacement for ls
brew "eza"
# Simple, fast and user-friendly alternative to find
brew "fd"
# Command-line fuzzy finder written in Go
brew "fzf"
# GitHub command-line tool
brew "gh"
# Open-source GitLab command-line tool
brew "glab"
# GNU implementation of the famous stream editor
brew "gnu-sed"
# Ambitious Vim-fork focused on extensibility and agility
brew "neovim"
# Open-source, cross-platform JavaScript runtime environment
brew "node"
# Cryptography and SSL/TLS Toolkit
brew "openssl@3"
# Fast, disk space efficient package manager
brew "pnpm"
# Search tool like grep and The Silver Searcher
brew "ripgrep"
# Organize software neatly under a single directory tree (e.g. /usr/local)
brew "stow"
# Terminal multiplexer
brew "tmux"
# Display directories as trees (with optional color/HTML output)
brew "tree"
# Fish-like fast/unobtrusive autosuggestions for zsh
brew "zsh-autosuggestions"
# Fish shell like syntax highlighting for zsh
brew "zsh-syntax-highlighting"
# OpenCode V2 - the AI coding agent for the terminal
brew "anomalyco/tap/opencode-v2", trusted: true
# --- Dev CLI dùng chung (gộp từ máy công ty) ---
brew "bc"
brew "deno"
brew "fx"
brew "gitleaks"
brew "glow"
brew "go"
brew "htop"
brew "jq"
brew "lazydocker"
brew "mkcert"
brew "rust"
brew "uv"
# --- Media / transcript ---
# Play, record, convert, and stream audio and video
brew "ffmpeg"
# Port of OpenAI's Whisper model in C/C++ (Metal-accelerated speech-to-text)
brew "whisper.cpp"
# Feature-rich command-line audio/video downloader
brew "yt-dlp"
# Incredibly fast JavaScript runtime, bundler, transpiler and package manager - all in one.
brew "oven-sh/bun/bun", trusted: true
# Command-line interface for 1Password
cask "1password-cli"
# Anthropic's official Claude AI desktop app
cask "claude"
# Terminal-based AI coding assistant
cask "claude-code"
# Monospaced typeface with programming ligatures for terminals and editors
cask "font-cascadia-code"
# Monospaced coding typeface with ligatures for programming operators
cask "font-fira-code"
cask "font-geist-mono-nerd-font"
# Monospaced typeface for Latin and Cyrillic
cask "font-ibm-plex-mono"
# Sans serif designed for interface text on screens
cask "font-inter"
# Monospaced coding face with a tall lowercase and programming ligatures
cask "font-jetbrains-mono"
# JetBrains Mono patched with Nerd Fonts developer icons
cask "font-jetbrains-mono-nerd-font"
# Neo-grotesque sans serif typeface for Latin, Greek and Cyrillic
cask "font-roboto"
# Monospaced San Francisco typeface for code and terminals
cask "font-sf-mono" if ADMIN
cask "anhnds/dotfiles/font-sf-mono-user", trusted: true unless ADMIN
# Monospaced Adobe typeface designed for coding
cask "font-source-code-pro"
# Replacement for Docker Desktop
cask "orbstack"
# Native database client for many database types
cask "tablepro"
# Vietnamese Telex input method
cask "ptrinh/viettelex/viettelex", trusted: true
# Colemak-DH keyboard layout
cask "colemak-dh" if ADMIN
cask "anhnds/dotfiles/colemak-dh-user", trusted: true unless ADMIN
vscode "anthropic.claude-code"
vscode "biomejs.biome"
vscode "github.github-vscode-theme"
vscode "google.google-antigravity"
vscode "willasm.obsidian-md-vsc"
npm "gitnexus"
uv "code-review-graph"
