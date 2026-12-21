cask "aims-usage" do
  version "0.29.0"
  sha256 "71f25d1d46d21889aa28483105d2c36bb129f0dcd5814e4cc0308c2a4036aead"

  url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/Aims-Usage-#{version}.dmg"
  name "Aims Usage"
  desc "Claude Code and Codex usage in the menu bar"
  homepage "https://aims.doguyilmaz.com"

  livecheck do
    skip "tapster"
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Aims Usage.app"

  uninstall quit: "com.doguyilmaz.aims.usage"
end
