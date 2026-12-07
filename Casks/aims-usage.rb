cask "aims-usage" do
  version "0.11.5"
  sha256 "d69a553aad7a7b5d908664ea338201648f20b0fcd11be77c03f58a2c5d0a807b"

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
