cask "aims-usage" do
  version "0.9.1"
  sha256 "17543d64dc0729c94a4110b2aa470d4b26da4a87aee4a243b9166d8c7dc4e3e0"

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
