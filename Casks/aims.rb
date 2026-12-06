cask "aims" do
  version "0.10.0"

  on_macos do
    on_arm do
      sha256 "eba341aadaa5edc774867a7e08f47553c1f6469bcba7629821e5d1e25355a59d"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "0e082cfe7a5cb3f4ab858cd252d8f2ea6d5ec6bf98f965c51c0cf479f1f56728"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "bb345e5009d9adaf7898abc2f2120ed31fbcb7fa35fa6f0bbf6c8ba56772221e"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "4d70454b5be2d03ca20b29128ca049a706abfe83dd5bd9fe4b9f14ec1d643f9e"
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
