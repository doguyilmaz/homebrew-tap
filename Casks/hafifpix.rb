cask "hafifpix" do
  version "2.0.3"
  sha256 "51bc00f1b737b495dca4d76db926295ebac358ef17d1b00c80da9535c7b754d6"

  url "https://github.com/doguyilmaz/hafifpix/releases/download/v#{version}/HafifPix-#{version}.dmg"
  name "HafifPix"
  desc "Optimize and convert images in batches"
  homepage "https://github.com/doguyilmaz/hafifpix"

  livecheck do
    skip "tapster"
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "HafifPix.app"
  binary "#{appdir}/HafifPix.app/Contents/Resources/bin/hafif"

  uninstall quit: "com.doguyilmaz.HafifPix"

  zap trash: [
    "~/Library/Caches/com.doguyilmaz.HafifPix",
    "~/Library/HTTPStorages/com.doguyilmaz.HafifPix",
    "~/Library/Preferences/com.doguyilmaz.HafifPix.plist",
  ]
end
