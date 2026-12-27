cask "tapster" do
  version "2.8.1"

  on_macos do
    on_arm do
      sha256 "22975b27ebc86796456f98f8019ac5c5096e9af7675024538f2a5f2dee4fea32"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "44df2a217ce386ff6b53a93da0e785cb59c6616fbc629d1cc61137010e78ea54"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "ed01d79b0c2d9460848fa3504fbd3865d04aa18724d9937330c93fe4ca881e74"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "94a5957afd68011d75c7c7b5c162bfcec568e4edea824329f483e8547b0c812e"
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
