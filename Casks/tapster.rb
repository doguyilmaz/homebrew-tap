cask "tapster" do
  version "2.12.0"

  on_macos do
    on_arm do
      sha256 "f3514c7de65b94b08b13509f48a6e236812d7d6783ea9cfacd264bf37b3c71c8"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5d797423c95147c794e6de5d957b0b298c653a04eb15ddd60328d6bc85fa6cb7"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "253dccc109c7318bae5512edf3e385ef580e965bf0e4b5ce6fe97cf3fd7d2ec3"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "f2b8dff30952b605153aad90c4d594e102c0550cc48a667680b88fc974a8db2b"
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
