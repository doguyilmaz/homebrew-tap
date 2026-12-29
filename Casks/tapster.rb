cask "tapster" do
  version "2.14.0"

  on_macos do
    on_arm do
      sha256 "c9a6216fb7c8e535655931de573738cb300830323b0dfc85c2082d50383a8411"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "f71cfd845d983f2f4d860cff3c5ffab660b329e0f7cf0be4fefdabcbc6e3523d"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "ddcdeb18ed8d622a0c3da331ae2fe07a6ffbd2197dfff62634b247a724bb90a1"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "8482931e625bbfdfc990fe0a64e79aa0eeb47c4645d138b9de367343f144e1ca"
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
