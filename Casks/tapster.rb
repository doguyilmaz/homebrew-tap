cask "tapster" do
  version "2.7.0"

  on_macos do
    on_arm do
      sha256 "2ba64140d7eb1602f2158472820786bc4914315fe5870b786d0f7de8e622dc81"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "0627fb8432b5f41819857d18c4d95550665bf09642a7e493f15fda7216df332b"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "8bb3b5ea6e5f1e9ba4f093a4b67ede2c08d70478386ac76f9ca9eaf0d648eb7e"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "5b354d74643a1c9a6500074b724a41a6d8e6c2e4dc2de9630f37e029aad74659"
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
