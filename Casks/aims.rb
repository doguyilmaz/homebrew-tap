cask "aims" do
  version "0.12.0"

  on_macos do
    on_arm do
      sha256 "dd43c301592f6273e684a3ae5d6112bb2ab757df60e2da7c4e12bbce5ad75544"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "685a61e71e2c03b7ba5288656f16d4583bcace57d9e4e12e948cd35c5c6e7fc3"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "32470de069e0daa3bf4ce6103d35869c2750670cd31d3326c2d94aa1cdf541b9"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "13dc0391e7ba0bf1b2d32fb7a6a6d8a6b66d83038282f6cf0072fabf3554224e"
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
