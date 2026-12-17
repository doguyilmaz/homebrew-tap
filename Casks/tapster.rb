cask "tapster" do
  version "2.6.8"

  on_macos do
    on_arm do
      sha256 "5127770c326bacce868b446f336d70cac607be380c24bde6437848d15680f8e3"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "72eaaf6ce9cc09af6d2d0d67b81dcf712677a0deddb06ac315ab54a0a043cd5a"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "4b64e1b6a28d594a1b7a3be640ad01f47e584edbb9ccfad375128f0ba4f11ee5"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "899cb33477b9d2c92829bf34efc1d9d34bbd757c33b95783b4abd6081e68112e"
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
