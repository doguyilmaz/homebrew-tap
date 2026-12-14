cask "hafifpix" do
  version "2.0.2"
  sha256 "0622972df041ae895f86c9c7020f7cfd7a620f13167cd5370088e77f162f94c3"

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

  zap trash: ["~/Library/Caches/com.doguyilmaz.HafifPix", "~/Library/HTTPStorages/com.doguyilmaz.HafifPix", "~/Library/Preferences/com.doguyilmaz.HafifPix.plist"]
end
