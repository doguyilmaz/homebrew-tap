cask "tapster" do
  version "2.11.0"

  on_macos do
    on_arm do
      sha256 "bcac7dbefa2db30ad8222b94b526650ff9b691d0a65b313ea2bf277001156967"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "98b138f93f0f735cd148314b50577972949596294d279a8dc668417288a45fe2"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "70c0d4ac4b1b60d7045a06e8c02e1c619b002f9eb4fa7073e1606a1c24e7ee20"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "3b167aa19affca112015a3bcb5b7ae994ad129e679ca20315d58d448ef6afa37"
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
