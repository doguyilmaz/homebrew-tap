cask "tapster" do
  version "2.5.0"

  on_macos do
    on_arm do
      sha256 "cf9719cb62080c8975ea4cda462e5a5d0d2b63abf8005eeb8f2e23351546f287"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "02ff69966287c3f3c900c365904bd8f06a7dce7324cb479f77ca0350abc1a15f"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "6b6b0ad886c6aefbf0f1590065bb8fe1135b8a3779d2c29009757a08f2afc5d3"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "f301259e3163b86138b008f2c0cf7feb7615127c79a5ac7d8173e22ac7661ce3"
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
