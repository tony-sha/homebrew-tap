cask "opendive" do
  version "1.0.2"
  sha256 "34630d838560dfd552f83fdaca24160c7e79ed0696f3b5a9346011dd1817b32d"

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
