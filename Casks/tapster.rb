cask "tapster" do
  version "2.13.0"

  on_macos do
    on_arm do
      sha256 "3f2c1953bc96ca1d199106fd0da7f384644ef60c8b1bbe882c7fad6c7902242e"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "606173df8a40f4760e9e3198589178351c9f48b88ba299c8412eda96ef014653"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "54cad7a5dd0be2637c34f5da0818b3205849327058c54510e3fb2380155452da"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "5c95812b58d4c516f26b05f72feb3633a8dda5f06ff9768bad29ddbb9fc33b64"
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
