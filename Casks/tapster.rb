cask "tapster" do
  version "2.6.0"

  on_macos do
    on_arm do
      sha256 "5fb1cacbb1090de0e553fcfeb67392d29acf372dd7f6ab2944aa6e1e9ce6f8e7"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "cab7888a4443e0ee5b3c27c227002a678dd58ab8a834d56990c971b1d0a3e7d2"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "66510376cdd229a58ca11d50e7e9218f33bc4a17b7a94a2b9527ff84f182e570"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "a6e173583c7206eb38fa1f10ee7c5a0ef9e365e545101203e787bbf6901a9d23"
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
