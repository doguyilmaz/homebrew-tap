cask "tapster" do
  version "2.6.5"

  on_macos do
    on_arm do
      sha256 "1c23da0216208abc65aaaf82e4a29a0388d7c44d63c9c531e8f87289d1a0dfb4"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "1d698589b409667f0ec7d982c4a89e90324c15e8ff70ea30e9003ade74a48b94"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "5f3b05d21f7d0d69c2efcb51ab1e308431d95012a109707269715655a23c6cbf"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "ebf547f695812c17c5c9378e28d08b8384cc5301983de225ea2de046f2db3d16"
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
