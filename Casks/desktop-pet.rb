cask "desktop-pet" do
  version "2.6.0"
  sha256 "40ce8c605b1bc95240dcc3b4d3a6a662903d826553d2d02f8cdebd18ef9dc0d2"

  url "https://github.com/wooyerine/desktop-pet/releases/download/v#{version}/pikgodong-#{version}-arm64.dmg"
  name "픽고동"
  desc "Pixel desktop pet that works alongside you"
  homepage "https://github.com/wooyerine/desktop-pet"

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
