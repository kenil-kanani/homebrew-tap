cask "notchfleet" do
  version "0.2.0"
  sha256 "15c53907f78ab7112a051a3002a927408454c59622c46ffc64cda3407d4e9ea0"

  url "https://github.com/kenil-kanani/notchfleet/releases/download/v#{version}/NotchFleet.dmg"
  name "NotchFleet"
  desc "Answer T3 Code agents from the MacBook notch"
  homepage "https://notchfleet.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "NotchFleet.app"

  uninstall quit: "app.notchfleet.NotchFleet"

  zap trash: [
    "~/Library/Caches/app.notchfleet.NotchFleet",
    "~/Library/HTTPStorages/app.notchfleet.NotchFleet",
    "~/Library/Preferences/app.notchfleet.NotchFleet.plist",
  ]
end
