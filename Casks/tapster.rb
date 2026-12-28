cask "tapster" do
  version "2.9.0"

  on_macos do
    on_arm do
      sha256 "f02c9ac101a5660f3354540ea1c792e978518a75a566c74279b4e815414e5fc2"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "eb4935f95f3f7f7a8eef4b803172c29c39a043ae253d451d153a386f57101f37"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "067ef74f7a3563052912da14584fe829442949807a3520d1483403ca60508674"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2ce6f286c235e2c1cc6fc566d2e6ffd6d843c00f8e24845d34e69d0630b33618"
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
