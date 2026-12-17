cask "tapster" do
  version "2.6.7"

  on_macos do
    on_arm do
      sha256 "9cfc19eab0028a6772307bc6a317ea44019d8a8709dd8dc19d07e7968cbb3174"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5e6f38145aae71d3147e74f35ad511af584390c821920d353ee2155a81acf251"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "8eb4cb9cc3592c8937c862d96e8f9d938d97aa63a8d35de0430996b674d1a42d"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "9f494efd814189cb2152378839530067b8ca1895f466ff357733e98814ea6aa6"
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
