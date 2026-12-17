cask "opendive" do
  version "1.0.0"
  sha256 "aca0f2203999b1a191a7eb8456bf46d28cdeb1a0a4558ea4f55b28b0394c0c85"

  url "https://github.com/tony-sha/opendive/releases/download/v#{version}/OpenDive-v#{version}-arm64.dmg"
  name "OpenDive"
  desc "Native macOS AI desktop agent with Liquid Glass HUD, local memory & Live Companion"
  homepage "https://github.com/tony-sha/opendive"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "OpenDive.app"

  zap trash: [
    "~/Library/Application Support/OpenDive",
    "~/Library/Preferences/com.opendive.mac.plist",
    "~/Library/Saved Application State/com.opendive.mac.savedState",
  ]
end
