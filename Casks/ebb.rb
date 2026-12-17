cask "ebb" do
  version "0.3.1"

  on_macos do
    on_arm do
      sha256 "38bbb56ca14889afb011369ac96f256e663436aa970811fe0aaa31e378c87109"
      url "https://github.com/doguyilmaz/ebb/releases/download/v#{version}/ebb_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "acca8d2122493e186387a22f5fec716f3ee550be5676a73e18a366f628d269b0"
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

  zap trash: ["~/.config/ebb", "~/.local/state/ebb"]
end
