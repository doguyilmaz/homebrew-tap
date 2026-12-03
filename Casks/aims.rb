cask "aims" do
  version "0.7.0"

  on_macos do
    on_arm do
      sha256 "3f77f419e5d85ac5bc681da28b103162636aa1fa5cb71c26e817c4e49e224cb8"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "93d101d19f2d5ebeb7be8e8123bf964f939adf8c6beaf04ae5e9d0e45376d7bc"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "15f7dbb2a3f039f69d0a26a4072ac94550e219a7ab36262908c68b2dd3c28dde"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "ff1453b69a8b49dd9004e48d4138667c7eeae8cb80c5abec4e995ae138caf4a1"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_amd64.tar.gz"
    end

    binary "aims"
  end

  name "aims"
  desc "Several Claude Code and Codex accounts on one machine"
  homepage "https://aims.apps.doguyilmaz.com/"

  livecheck do
    skip "tapster"
  end

  bash_completion "completions/aims.bash"
  zsh_completion "completions/aims.zsh"
  fish_completion "completions/aims.fish"

  zap trash: "~/Library/LaunchAgents/com.doguyilmaz.aims.keepalive.plist"
end
