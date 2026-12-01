cask "pikgodong" do
  version "2.7.1"
  sha256 "3f421fdb08b3c41ee41a5c620780b5335379263e7f2206c2138633a6113ee79c"

  url "https://github.com/wooyerine/pikgodong/releases/download/v#{version}/pikgodong-#{version}-arm64.dmg"
  name "픽고동"
  desc "Pixel desktop pet that works alongside you"
  homepage "https://github.com/wooyerine/pikgodong"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself from GitHub Releases; let brew leave it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "픽고동.app"

  zap trash: [
    "~/Library/Application Support/desktop-pet",
    "~/Library/Preferences/com.wooyerine.desktop-pet.plist",
  ]
end
