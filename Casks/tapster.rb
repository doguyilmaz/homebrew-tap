cask "tapster" do
  version "2.4.0"

  on_macos do
    on_arm do
      sha256 "5963133eac8ea66a45ceb893d5c0fd7690556fc48f1bd03028daa1799ef7ab8f"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "07eb01e23477071d051e17303e04f33c6de3909dc2e2dd69e3b31515a2543801"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "3c619e72c8045a2b09381fec948f1ec5e32095a2e8640c32c366e29d7d014cc8"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "7e5ca823d966e4a27a2dbca538077c51af7054f89a4c129888e84af1c2c0bd6a"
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
