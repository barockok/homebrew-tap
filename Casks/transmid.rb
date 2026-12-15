# Template for Casks/transmid.rb in barockok/homebrew-tap. The release workflow (.github/workflows/release.yml)
# writes the whole cask from this file with macos/scripts/render-cask.py: the two @-marked fields below become the
# version (without the v) and the sha256 of the DMG. Edit the cask here, not in the tap.
cask "transmid" do
  version "0.2.1"
  sha256 "ef9217ef4a2d727856b6a34cb0f6e95558cfcc373e6ed6284908f2304c8482b4"

  url "https://github.com/transmid-dev/transmid-relay-release/releases/download/v#{version}/Transmid-#{version}.dmg"
  name "Transmid"
  desc "Menu bar app that sets up and runs the Transmid relay on your Mac"
  homepage "https://github.com/transmid-dev/transmid-relay-release"

  livecheck do
    url "https://raw.githubusercontent.com/transmid-dev/transmid-relay-release/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Transmid.app"

  # The relay's launch agent runs the engine inside the app; stop it with the app.
  uninstall launchctl: "dev.transmid.relay"

  # Only the app's own preferences and caches. The relay's config and data are the user's and stay.
  zap trash: [
    "~/Library/Caches/dev.transmid.relay.app",
    "~/Library/HTTPStorages/dev.transmid.relay.app",
    "~/Library/Preferences/dev.transmid.relay.app.plist",
  ]
end
