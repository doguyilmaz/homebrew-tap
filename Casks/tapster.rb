cask "tapster" do
  version "2.18.0"

  on_macos do
    on_arm do
      sha256 "8661d4dc12b8a0477d870ad2eeffaa63a8885cf6c26338d3780b21510103abd8"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "64b1b0d344ebba589fdd8fad6156fc8982cd3b651d31ce25fde6701ec8ff969c"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "81d1392fc8352e436da6a9193b60bd35c4a1fa2ffdf554153c23e89d714d3c87"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "1573f60efdfc15e01a29cd88e5deffebcc1869af73710193869ab2cd6823c73b"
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
