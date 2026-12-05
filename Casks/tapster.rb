cask "tapster" do
  version "2.4.3"

  on_macos do
    on_arm do
      sha256 "261344ddd8ed6a8f2ff26ff7cbd7ef30dd93d6ff123e25ade9c26bfc71f7731d"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "df51bd670e64b519ef4d404568d42fc371222a4d33642a0521f17d6fb8291126"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "1228356b0205654a32bbf4b330401c7129fbbfdf1d4b8af88eb9c5fe825f6e27"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "d7facecbb1015108099364f46a2c42b4b8dab720ad0f35a903db628749a86feb"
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
