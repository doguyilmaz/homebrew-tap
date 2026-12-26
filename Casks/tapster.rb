cask "tapster" do
  version "2.8.0"

  on_macos do
    on_arm do
      sha256 "c084706ec1956bc5f82a59561a5ce6340d35117ed7081f0f53b1ee8ee255a12b"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "a89349a28f25098841a30108e999e9aa7d4fefd86ec793327167a7314e8fe543"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "cc56fd2c0479002122776e35db139980b503a9c9732b2b5e2cd1a47c98312e0d"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "c274ad84768910fb40b976ca0a0c8cb37b1e7d07bfc5366c765b081c138c8bed"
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
