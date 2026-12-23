cask "keeforge" do
  version "1.24.0,94"
  sha256 "fdd12a9f626b1eecb8fecfbc9dc3e41551e48125621a379e3cdea90471af9058"

  url "https://github.com/KeeForge/KeeForge/releases/download/v#{version.csv.first}/KeeForge-#{version.csv.first}-b#{version.csv.second}.zip"
  name "KeeForge"
  desc "KeePass-compatible password manager"
  homepage "https://keeforge.com/"

  livecheck do
    url "https://keeforge.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "KeeForge.app"

  uninstall quit: "com.keevault.app"

  zap trash: [
    "~/Library/Application Scripts/com.keevault.app",
    "~/Library/Application Scripts/com.keevault.app.autofill",
    "~/Library/Application Scripts/group.com.keevault.shared",
    "~/Library/Caches/com.keevault.app.sparkle",
    "~/Library/Containers/com.keevault.app",
    "~/Library/Containers/com.keevault.app.autofill",
    "~/Library/Group Containers/group.com.keevault.shared",
    "~/Library/Preferences/com.keevault.app.plist",
    "~/Library/Preferences/group.com.keevault.shared.plist",
  ]
end
