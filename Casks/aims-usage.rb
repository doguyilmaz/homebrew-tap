cask "aims-usage" do
  version "0.10.0"
  sha256 "84c9c4e8dbb5cd714f780b1436c03aba339eff53ec3529f01650eff97a1ee4ce"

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
