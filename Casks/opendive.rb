cask "opendive" do
  version "1.0.1"
  sha256 "02ddc99f88ac725faa03bd1914d45e65e2dd0b5d9d08e6c9bbc510acc6363823"

  url "https://github.com/tony-sha/opendive/releases/download/v#{version}/OpenDive-v#{version}-arm64.dmg"
  name "OpenDive"
  desc "Native macOS AI desktop agent with Liquid Glass HUD, local memory & Live Companion"
  homepage "https://github.com/tony-sha/opendive"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "OpenDive.app"

  zap trash: [
    "~/Library/Application Support/OpenDive",
    "~/Library/Preferences/com.opendive.mac.plist",
    "~/Library/Saved Application State/com.opendive.mac.savedState",
  ]
end
