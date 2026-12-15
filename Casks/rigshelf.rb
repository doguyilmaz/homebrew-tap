cask "rigshelf" do
  version "0.3.0"

  on_macos do
    on_arm do
      sha256 "a6c04b348b92454093e43c1d1d071600f86f869e5c764f6f67cc4146431cb089"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "ca1d58179372f951b2ff5380c08609cff1aec1f88394aa21787cb85bc1440f3d"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "86baf96bec66ac3d7efc104c3705dcceffaf48ebd4e9e1a46041aaa3e28748b9"
      url "https://github.com/doguyilmaz/rigshelf/releases/download/v#{version}/rigshelf_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "d6738382cddbb372fe0bfb89058667c6fffa39ccc3d7dd8066f9134efb44310f"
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
