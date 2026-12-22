cask "aims" do
  version "0.32.0"

  on_macos do
    on_arm do
      sha256 "e4ff28a82892c3f4f0b40ba1472dc73d1e8c3848ca012a101efcbddae06001c0"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "6caeb6df99617fbb566bf4f4d3085d364f6fa58bc9f8aab5b1a7aa84c170eaf0"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "1435160cd192e6c28b3d6c72bab99efc0ee449dec78c863cc3ffde29960b7dc5"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "82e2606d34239c8f4deefc7b5e0bb98677d78a126213aacd50d2101b5e9ce7ef"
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
