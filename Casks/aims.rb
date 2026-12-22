cask "aims" do
  version "0.31.0"

  on_macos do
    on_arm do
      sha256 "1da54d775f5af6f99b12a8200e06f4c271c9d5d2252fbafe06458b073ee3f2ed"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "6d0d786a08bf6dfe439a5af705f53ba12dfafb0f8f6ba3cc48ed6dcfc15d86d8"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "fca1914dc24c5f2fe749ed97231261bbdaa1e9c2def124a8d729aeb0736af968"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "455786197fb7b6e1291e71ab736257b704ae5ec5f4534a1308ede771f5a95e85"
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
