cask "tapster" do
  version "2.4.1"

  on_macos do
    on_arm do
      sha256 "60483bf8802f2ee81c85351f9269cb5bd72badc2ce7fc0dbecb495902713f04a"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "bbc19a9a4d28f0ab900224c4161b028b6c21a864d78cf9f4ed37652dc42fc300"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "beebbc517dee2f7a466497e425919d7130d1f9bd8dd8fc6db76741951359730d"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "81cd7f6a02998dab7044e3c3e36f93f86e60cecd06c62db84918a4b9638f6f5e"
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
