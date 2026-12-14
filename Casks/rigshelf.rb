cask "rigshelf" do
  version "0.2.0"

  on_macos do
    on_arm do
      sha256 "617aead74f90822b03949cbc7118582cf9732a0bfeaf3f805e973af54878e601"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "77936fc138fd82d78dadf6473aaa2ceb7bfabeb4c8c00ab8fc1d60f705d99121"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "e96864bcfc90030f3d40685c113a3513dbf47de999ad46dc27ec7274174a1fad"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "de88d74eb83c89a1771b8b10e8c0d6cb185f5227c50f8438260e0f54f73a8ddc"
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
