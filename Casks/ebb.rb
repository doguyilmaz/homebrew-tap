cask "ebb" do
  version "0.3.2"

  on_macos do
    on_arm do
      sha256 "34aaf79fe62d2d306374a9a72ed5f1f756135d8badf7a09416248a32f855f383"
      url "https://github.com/doguyilmaz/ebb/releases/download/v#{version}/ebb_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "70a5cb0e1b6a86d4036961840b8b692a79357b462d2e45defadc0f233be552f1"
      url "https://github.com/doguyilmaz/ebb/releases/download/v#{version}/ebb_#{version}_darwin_amd64.tar.gz"
    end
  end

  name "ebb"
  desc "See where your disk space went and win it back safely"
  homepage "https://github.com/doguyilmaz/ebb"

  livecheck do
    skip "tapster"
  end

  depends_on :macos

  app "ebb.app"
  binary "#{appdir}/ebb.app/Contents/Helpers/ebb"

  uninstall launchctl: "com.doguyilmaz.ebb"

  zap trash: [
    "~/.config/ebb",
    "~/.local/state/ebb",
  ]
end
