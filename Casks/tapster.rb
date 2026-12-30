cask "tapster" do
  version "2.17.0"

  on_macos do
    on_arm do
      sha256 "54b686142e4398c4cb84499b57e5fc77881f07eacbc541840b23bd9855ec2aa0"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "1d238bdcba3b365a5ffca96c826c7fc95125ae62d5855a80901a06bbcfc08842"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "23eb3b064f06dc464a22e5a966f993248698c1988e11bcb20ce7a94caff3d57a"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "59de4cfd10fe1c293d2c051e21ddb4b04e8a556ff8bef1dee1558789cae2ba51"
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
