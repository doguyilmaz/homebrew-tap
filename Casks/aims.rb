cask "aims" do
  version "0.11.2"

  on_macos do
    on_arm do
      sha256 "c6bc8d8eee49dd3297fbe91ed9b55e300a425b2d3ffd5f090f622c4159c2b9c7"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "26c4b0943845d76eba9e0704d7d7e98b6b5127514806cc8507b6df4230cafd41"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "1f7304bfe7e8b215ba49cfb89650f9066f1a9c79ed81656c5838b2493c6cbaaa"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "c9fba8779454c3eb402996687ed55efb086ccfb8b2b656cb9bc6da11d4899b81"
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
