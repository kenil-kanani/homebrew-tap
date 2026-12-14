cask "notchfleet" do
  version "0.1.0"
  sha256 "841922fbff5a86d430e498db7f1df253622a117adee9013f96aeccfbdb9852a8"

  url "https://github.com/kenil-kanani/notchfleet/releases/download/v#{version}/NotchFleet.dmg"
  name "NotchFleet"
  desc "Answer T3 Code agents from the MacBook notch"
  homepage "https://notchfleet.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "NotchFleet.app"

  uninstall quit: "app.notchfleet.NotchFleet"

  zap trash: [
    "~/Library/Caches/app.notchfleet.NotchFleet",
    "~/Library/HTTPStorages/app.notchfleet.NotchFleet",
    "~/Library/Preferences/app.notchfleet.NotchFleet.plist",
  ]
end
