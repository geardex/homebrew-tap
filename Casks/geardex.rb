cask "geardex" do
  version "1.12.3"
  sha256 "a473250aef0a55b90f8d44d5f8e67e179c22899abd141928a60d146b87417739"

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
