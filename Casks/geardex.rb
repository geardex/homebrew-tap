cask "geardex" do
  version "1.11.5"
  sha256 "eafdc212da604f41637c71f9caf47716ca2711610481a669ca0f658ed445e19d"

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
