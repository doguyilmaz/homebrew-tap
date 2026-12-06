cask "aims" do
  version "0.11.1"

  on_macos do
    on_arm do
      sha256 "9e6f441d8e1210aa7f576fce8029be72787b2ee9ad714373c02de8c90a1723a0"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "898b248789c9c532477bafecab6425a6946c11325c83ea1b22c229f86781978b"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "d0bfaaa3ac2f19608d9407697ef8521a3dd1aa463c9dee31f19591a5bf3427bc"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "b8bfaa598ca2d2b57f72522f390c1f8915163fab0afc2baffcf471e8a587506d"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_amd64.tar.gz"
    end

    binary "aims"
  end

  name "aims"
  desc "Several Claude Code and Codex accounts on one machine"
  homepage "https://aims.doguyilmaz.com"

  livecheck do
    skip "tapster"
  end

  bash_completion "completions/aims.bash"
  zsh_completion "completions/aims.zsh"
  fish_completion "completions/aims.fish"

  zap trash: "~/Library/LaunchAgents/com.doguyilmaz.aims.keepalive.plist"
end
