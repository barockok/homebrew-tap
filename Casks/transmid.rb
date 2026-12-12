# Template for Casks/transmid.rb in barockok/homebrew-tap. The release workflow (.github/workflows/macos-release.yml)
# writes the whole cask from this file with macos/scripts/render-cask.py: the two @-marked fields below become the
# version (without the v) and the sha256 of the DMG. Edit the cask here, not in the tap.
cask "transmid" do
  version "0.1.0-rc.42"
  sha256 "91aeae8d88c7d3c79a41b257b101a84235e51b6f27dbb9abd3f640b468a7cd01"

  url "https://github.com/barockok/transmid-releases/releases/download/v#{version}/transmid-#{version}.dmg"
  name "Transmid"
  desc "Menu bar app that sets up and runs the Transmid relay on your Mac"
  homepage "https://github.com/barockok/transmid-releases"

  livecheck do
    url "https://raw.githubusercontent.com/barockok/transmid-releases/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "transmid.app"

  # The relay's launch agent runs the engine inside the app; stop it with the app.
  uninstall launchctl: "dev.transmid.relay"

  # Only the app's own preferences and caches. The relay's config and data are the user's and stay.
  zap trash: [
    "~/Library/Caches/dev.transmid.relay.app",
    "~/Library/HTTPStorages/dev.transmid.relay.app",
    "~/Library/Preferences/dev.transmid.relay.app.plist",
  ]
end
