cask "tapster" do
  version "2.8.2"

  on_macos do
    on_arm do
      sha256 "59d3ee547398d7cd812af40fd06fe7969768b0c706f7822acfc4602618a4c428"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "da35e5b999a307c7b60bd4f92924a81fe67c6cd75c95b0423172196b93bee664"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "b4be03f3d2233da35e27ad36d627b823c655c2519af3c50fb2c81851e5a7bab4"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "bc4793e962dd7028603d363b1535bc42b10b319f922eabbb6e99ebfbea082e14"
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
