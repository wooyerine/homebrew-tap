cask "pikgodong" do
  version "2.7.0"
  sha256 "2371f3665492524c21961ed46bb560441c22ad725b2f0bff58b7ca153f76933b"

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
