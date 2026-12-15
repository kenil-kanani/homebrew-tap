cask "notchfleet" do
  version "0.2.2"
  sha256 "9b46484db29ac6c3eccfab25b3887592bcf43e47b40387d7e0d53857153be5a7"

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
