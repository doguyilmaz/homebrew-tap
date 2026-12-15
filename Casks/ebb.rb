cask "ebb" do
  version "0.3.0"

  on_macos do
    sha256 "ee3f4fdd8278aabc7161acc6a9ed61e7c21c861732f2a1b2ab41705ffd96c350"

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
