cask "tapster" do
  version "2.15.0"

  on_macos do
    on_arm do
      sha256 "86a325289af65173eaf55b5d74f051dce0fbcb255213c9bc103d47fe1759042b"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "19618c61dd2da2a365b894b3ea44f7779875193a909cb7424c86246c49557ad4"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "8dabeb2448feade43df6cab4787cc9a2e997f35e9d632946f68edbe9e4d084a3"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "35599b76bab01aa8744ae4491c72ddeef40562a8c3b927d3673175aa5fc5ec99"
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
