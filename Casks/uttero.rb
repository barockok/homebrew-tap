cask "uttero" do
  version "0.1.14"
  sha256 "53cf3a89c3f36ca4cbf1533dfade24f20a5b10d7f832d8043df4a21da0fff79e"

  url "https://github.com/barockok/uttero/raw/main/uttero-#{version}.dmg"
  name "uttero"
  desc "Menu bar app for talking to every Claude Code session by voice or text"
  homepage "https://uttero.dev/"

  livecheck do
    url "https://raw.githubusercontent.com/barockok/uttero/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "uttero.app"

  zap trash: [
    "~/.uttero-osx",
    "~/Library/Caches/dev.uttero.app",
    "~/Library/HTTPStorages/dev.uttero.app",
    "~/Library/Logs/uttero",
    "~/Library/Preferences/dev.uttero.app.plist",
  ]
end
