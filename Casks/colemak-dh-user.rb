# Như cask "colemak-dh" nhưng cài vào ~/Library/Keyboard Layouts bằng stanza `artifact`
# (stanza `keyboard_layout` của brew luôn đòi sudo) -> dùng được trên máy không phải admin.
cask "colemak-dh-user" do
  version "2.0.0"
  sha256 :no_check

  url "https://github.com/ColemakMods/mod-dh/archive/refs/heads/master.tar.gz"
  name "Colemak-DH Keyboard Layout (per-user)"
  desc "Colemak mod for more comfortable typing (DH variant), no admin rights needed"
  homepage "https://colemakmods.github.io/mod-dh/"

  conflicts_with cask: "colemak-dh"

  artifact "mod-dh-master/macOS/Colemak DH.bundle",
           target: "~/Library/Keyboard Layouts/Colemak DH.bundle"

  caveats "Log out và log in lại, rồi thêm \"Colemak DH\" trong System Settings → Keyboard → Input Sources."
end
