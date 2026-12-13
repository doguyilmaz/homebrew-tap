cask "ebb" do
  version "0.2.1"

  on_macos do
    sha256 "f576351ddfec8cd41bee13673eb47289b439a982403de05086fbfcfe5ac7bc0d"

    url "https://github.com/doguyilmaz/ebb/releases/download/v#{version}/ebb_#{version}_darwin_universal.tar.gz"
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

  zap trash: ["~/.config/ebb", "~/.local/state/ebb"]
end
