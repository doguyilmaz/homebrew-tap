cask "tapster" do
  version "2.6.1"

  on_macos do
    on_arm do
      sha256 "5375db7b39c6ad423af523fff663279b527b0c6c0a28216f9a7a687b05b0fc77"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "34d9537d2d3b66d65c725b38c086834eafd50cea671c3b794f7e051f6a721673"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "39c91f53a19a6ac01c817a060cd1566667fbaa670eab0c51ccd414b08465e4a2"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "41d61e404a32121adbcda04c26382562fa63c1ab89ba5d3665d3751d3e3fbde8"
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
