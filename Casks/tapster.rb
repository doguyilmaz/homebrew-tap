cask "tapster" do
  version "2.6.3"

  on_macos do
    on_arm do
      sha256 "04bd8fa2a3c4f61d5941307a0873b2befc5be4778a173f6c98992a0a63b33b98"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "89f4090b58eb51bf9cb36f81309c2ae6f048bb122845bf9d6254db08df581918"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "688fcaef005ed7b330a857792f3390de92ddfadd6bc5d83d1daf4bbd355e1a1f"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "356550e4df4e410bed0fd4554b88486221f12728a4a24f63b82a1b59f5b06ca0"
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
