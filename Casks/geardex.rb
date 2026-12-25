cask "geardex" do
  version "1.12.0"
  sha256 "ec8314c5b75dc3836a084883e0189ef3671ef7155294010821c390a0bc1a765b"

  url "https://github.com/dylandersen/geardex-public/releases/download/mac-v#{version}/GearDex-#{version}.dmg"
  name "GearDex"
  desc "Gear, shoot and business manager for photographers and filmmakers"
  homepage "https://www.geardex.app/"

  livecheck do
    url "https://github.com/dylandersen/geardex-public/releases/download/mac-latest/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "GearDex.app"

  uninstall quit: "com.geardex.mac"

  zap trash: [
    "~/Library/Application Scripts/com.geardex.mac.widgets",
    "~/Library/Application Support/com.geardex.mac",
    "~/Library/Caches/com.geardex.mac",
    "~/Library/Containers/com.geardex.mac.widgets",
    "~/Library/Group Containers/5FQPPJ974S.com.geardex.mac",
    "~/Library/HTTPStorages/com.geardex.mac.binarycookies",
    "~/Library/LaunchAgents/GearDex.plist",
    "~/Library/Logs/com.geardex.mac",
    "~/Library/Preferences/com.geardex.mac.plist",
    "~/Library/WebKit/com.geardex.mac",
  ]
end
