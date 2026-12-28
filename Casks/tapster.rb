cask "tapster" do
  version "2.10.0"

  on_macos do
    on_arm do
      sha256 "9d54f30123b27e64d9ecbcda20c0878988d35fd9cbe5860a39e05133fac2f310"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "cc4568facc77e332ecb7a2b2efd3d5964b32617ba42f88989fd5d5966b3d8f39"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "5d50cd251121a921a5b3b5d4d4728803c00b5f6a685aebd6383745a80122effd"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "f2046c2d466587a198dfa3d8ffc96a2817a95849a3986df723779dc4b224e077"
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
