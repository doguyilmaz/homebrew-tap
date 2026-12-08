cask "aims" do
  version "0.13.0"

  on_macos do
    on_arm do
      sha256 "c06855848679c4c4cc298a54ab6b2e030209a76b0c9b9be6ddffbf14ab48b759"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "c23ccd3f8c76e6ee8fd65002790827e6f7ec9fa2ca4e4094379268f48d74791f"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "4cd8a0db69850c006f62541ad7b639afc36772eb6ea5fc7f5b41f67e3b3b4ce7"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "3c8b0e8a9b8c1626bf2426558c4354b1c48aa83eb4ea6d92782c4d26c0686394"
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
