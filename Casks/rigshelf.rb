cask "rigshelf" do
  version "0.2.1"

  on_macos do
    on_arm do
      sha256 "c8b2720affb248bccd9649814db8d0426ab3956e2b457e038ef4d59ad3f22025"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "204a7e8021e6c2cbe254cd823e217e85eebb7aa1916d3004706eb47468330342"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "a66667a697e3091c9b9e8d032bbaa6611ab37db2da29e23fb23e9b575276ff0b"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0b3232616a9781c317888592bed747b4d5b22006faf8b5dd8cbed8946ff096fc"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_linux_amd64.tar.gz"
    end
  end

  name "rigshelf"
  desc "Set up coding agents for each project from your own library"
  homepage "https://github.com/doguyilmaz/rigshelf"

  livecheck do
    skip "tapster"
  end

  binary "rigshelf"
end
