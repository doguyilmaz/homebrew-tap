cask "aims" do
  version "0.22.0"

  on_macos do
    on_arm do
      sha256 "8dcca8347948ed7c6e52112ef81e5c9eb4aa3602b7f65d5f2e44d99cdc09383b"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "d607487b4618e6ef9b0354aa33a6a9e0eec72e6c238b8805f88af10a360f583e"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_darwin_amd64.tar.gz"
    end

    app "aims.app"
    binary "#{appdir}/aims.app/Contents/MacOS/aims"
  end
  on_linux do
    on_arm do
      sha256 "1edb86a8f4e6d41bc8b5e4c2336d76fd79c1ad92dde6fdae2030839dd80f1599"
      url "https://github.com/doguyilmaz/aims/releases/download/v#{version}/aims_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "b0f654da2739e3a0549fa9ae558a431cbe2eb4f8fcff37bffa1faceb195eaa84"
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
