cask "tapster" do
  version "2.6.9"

  on_macos do
    on_arm do
      sha256 "7b529a66cc25928af177f0752747e9c43eaae45964987812d3ccb74c0364609e"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5f0dfa61780be0ed87968997ad136d6ebf6921b27ce3492a97678a117cb93f34"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "1d3ec6c8be7b468b42cbc6572c06b0d2e79cbedfbf2bbed6836abf25db67183a"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "678883a5b0c83bf069f8c30c2f63718dc5e22e65372f52f1a338ec459880df9a"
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
