cask "tapster" do
  version "2.4.2"

  on_macos do
    on_arm do
      sha256 "ae21caf7553eb2ce00f90481301901349bf7ca375ab26802c5acfbdadf932243"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "beb281a4981cfa40eb3625ddf28de0d40ffba85b3ac36378d4b5c603647c91e2"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "bc7d3e681f5eeaca9243d3416828441191222a99156689326f90b5d48e9fcaae"
      url "https://github.com/doguyilmaz/tapster/releases/download/v#{version}/tapster_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "8697000cbba01ee9ab4a2b49bf9d52b3dd2e0745ccfbfc73a0568b3dc1a2a5cf"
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
