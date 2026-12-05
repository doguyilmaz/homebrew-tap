cask "aims" do
  version "0.8.0"

  on_macos do
    on_arm do
      sha256 "e03cf9eefaa657f72f8ede403d4ee09cff25f4a0857e4d42be5acd8c81b9b68f"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "8c002506d2074df2c8742f226da2fd187ea7f3b6e8be24a1cfdd4e060f9d6701"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "ad200ec60d9837dbe5d6811f7cc8b988d9da3e66591c3d7c2ff3fe541d6d34e9"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0e3523b350aa1051f492936bdc48de15f11048bd6c50056e07794a34da79efb9"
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
