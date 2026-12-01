cask "copied" do
  version "1.3.5,21"
  sha256 "57c26c9b1b5ff43d93faeb39c27b097f1ea07574ffed32d8d095d3cce9012b5b"

  url "https://github.com/MagnetonIO/copied-app/releases/download/v#{version.csv.first}/Copied-v#{version.csv.first}-build#{version.csv.second}.pkg"
  name "Copied"
  desc "Clipboard manager with search, lists, and iCloud sync"
  homepage "https://www.getcopied.app/"

  livecheck do
    url "https://www.getcopied.app/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :sequoia

  pkg "Copied-v#{version.csv.first}-build#{version.csv.second}.pkg"

  uninstall quit:    "com.magneton.copied",
            pkgutil: "com.magneton.copied.installer"

  zap trash: [
    "~/Library/Application Support/Copied",
    "~/Library/Caches/com.magneton.copied",
    "~/Library/Preferences/com.magneton.copied.plist",
    "~/Library/Saved Application State/com.magneton.copied.savedState",
  ]
end
