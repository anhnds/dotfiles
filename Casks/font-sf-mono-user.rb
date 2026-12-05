# Như cask "font-sf-mono" nhưng không chạy .pkg (cần root): bung payload của .pkg rồi đặt font
# vào ~/Library/Fonts/SF Mono -> dùng được trên máy không phải admin.
cask "font-sf-mono-user" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Mono.dmg"
  name "SF Mono (per-user)"
  desc "Monospaced San Francisco typeface, installed without admin rights"
  homepage "https://developer.apple.com/fonts/"

  conflicts_with cask: "font-sf-mono"

  preflight_steps do
    run "/usr/sbin/pkgutil", args: ["--expand-full", "{{staged_path}}/SF Mono Fonts.pkg", "{{staged_path}}/pkg"]
  end

  artifact "pkg/SFMonoFonts.pkg/Payload/Library/Fonts", target: "~/Library/Fonts/SF Mono"
end
