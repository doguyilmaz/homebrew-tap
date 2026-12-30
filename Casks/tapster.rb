cask "tapster" do
  version "2.16.0"

  on_macos do
    on_arm do
      sha256 "b899775b23e79605e17831bebe7567089d3d7db333d9f89dd5732c8b4a438ce8"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "4ac521d43ed7220f63c6b9a77cf7cce19e7f707a2448db9779aa2de0095aa1d6"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "805ab504d55ebfc9407f4d2a7c8c205bd64815a484fff0b35db6cdc028a45a15"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "ac37d620501d002bb8b2a69f3dcab52d481359cf8559fb408b89c03067daeea6"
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
