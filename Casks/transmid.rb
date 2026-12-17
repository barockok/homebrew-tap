# Template for Casks/transmid.rb in barockok/homebrew-tap. The release workflow (.github/workflows/release.yml)
# writes the whole cask from this file with macos/scripts/render-cask.py: the two @-marked fields below become the
# version (without the v) and the sha256 of the DMG. Edit the cask here, not in the tap.
cask "transmid" do
  version "0.2.6"
  sha256 "aa39c0bd243f681154abd21c0d5a02edb34b5f0d7139d6b6f2cbeb0f5744c529"

  url "https://get.transmid.dev/v#{version}/Transmid-#{version}.dmg",
      verified: "get.transmid.dev/"
  name "Transmid"
  desc "Menu bar app that sets up and runs the Transmid relay on your Mac"
  homepage "https://transmid.dev"

  livecheck do
    url "https://get.transmid.dev/appcast.xml"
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
