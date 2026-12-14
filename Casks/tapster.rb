cask "tapster" do
  version "2.6.4"

  on_macos do
    on_arm do
      sha256 "e0140f4a0bc68c1e3f7b4f866632aacd498244d9c7a343c7cbbc67661cd0b0c0"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "d184989caf2554caef2e3302a1bb456feac1f06759358b2f565ffe6663f76359"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "72f53e71bded45fd5d5821cf0a8218fd0c5040e30a2f82a43e8abcd8b8bf2e44"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "a5fad43e0ae7be259643dc88523301351ed264ed66868241318fec1bd1fcf9c8"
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
