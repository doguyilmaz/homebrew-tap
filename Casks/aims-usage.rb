cask "aims-usage" do
  version "0.35.3"
  sha256 "0eb844a08da18ab1538db097fca57753bd5362e47e7851ec51d289b5b3c9bdb5"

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
