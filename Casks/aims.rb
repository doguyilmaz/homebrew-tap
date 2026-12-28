cask "aims" do
  version "0.35.2"

  on_macos do
    on_arm do
      sha256 "e015a8f1bb1f0567c36219f60814ba7a0aa3610b404491957752352e1ad23c5b"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "c2cc55aa37febd0f7ad23cbf2b8a7b97d8f315203531986cfc75d1e6d958eb73"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "9d4c4140f4f684921bebfc260be43e1b5c3138ffaf6fbf2d174e71901c716ab0"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "ddf9d7ce5c9ce48cdeb2a59c09c401b7874608ba3380ce4e69dd8f61e593ba1a"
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
