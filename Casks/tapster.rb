cask "tapster" do
  version "2.6.2"

  on_macos do
    on_arm do
      sha256 "c7fe6815d98d4598f3375fe0f0620eb80d2acd3f57c629cd63be3f2b4e3dd58c"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "7e4b0d50cdc9321ba55adc4a7f72194c1083f8c398499298605e3cc0038eca05"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "87d20cc097018c89b365c2194cdbe6c7bf71a3ffa11caace50ff8e41d8a1c19c"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2fa4c248e1f01f47759fb08399857f94faa6aa3ddb401d060524333ad283eb72"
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
