cask "tapster" do
  version "2.6.6"

  on_macos do
    on_arm do
      sha256 "b8de3ebc110bb0b300a7e5d61269fdaba3d84a25c6a24e852c35a3dcbdcf35bb"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "e3473470e641d35116126ea9384e79f9c9f44077353d9f787e277d5b54cae710"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "2b4e496142216e5a57a6ac468230abc3fe0e4187d3ca95c2cafdfeb661af3b54"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "1943184893817568391cb677260019c3d5ee65cb46cb5094b2dd963859498b94"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_amd64.tar.gz"
    end
  end

  name "tapster"
  desc "Sign, notarize and publish your releases from one Homebrew tap"
  homepage "https://github.com/doguyilmaz/tapster"

  livecheck do
    skip "tapster"
  end

  binary "tapster"
end
