cask "aims" do
  version "0.35.3"

  on_macos do
    on_arm do
      sha256 "0804c3ff642a93ae9c6efd052b95680bdb57ff491c0a36c574338a8704c99417"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "4ef17763f18aac4e18d6fff2b8c008df6fac377edcdab354f49731a4b4a9bcf0"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "a4e401f95d2fc21330e20a3f27f85407c7522f66f7a38858569efee1f9e1e55b"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "c2efd44563dc9328d9bb4f49b7ffba598ce79ca3dc9966d44ea750c505b977f0"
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
