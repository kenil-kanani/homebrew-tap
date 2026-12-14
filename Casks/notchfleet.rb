cask "notchfleet" do
  version "0.2.1"
  sha256 "a1575b002550fe75242d4cdfc788a1d2caad60903cf0174251578ad917742f19"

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
