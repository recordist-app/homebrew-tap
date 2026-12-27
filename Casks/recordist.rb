cask "recordist" do
  version "1.2.1"
  sha256 "838d8676c9437e0a14e1a8a1a2752067bfbb1e908e05c239318a8abbf52a5211"

  url "https://recordist.app/get/mac/v/Recordist_#{version}_aarch64.dmg?from=brew"
  name "Recordist"
  desc "Memory of every conversation that matters, kept on your own devices"
  homepage "https://recordist.app/"

  livecheck do
    url "https://recordist.app/get/mac/info"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Recordist.app"

  uninstall launchctl: "Recordist",
            quit:      "app.recordist.desktop"

  zap trash: [
    "~/Library/Application Support/app.recordist.desktop",
    "~/Library/Caches/app.recordist.desktop",
    "~/Library/HTTPStorages/app.recordist.desktop",
    "~/Library/Logs/app.recordist.desktop",
    "~/Library/Preferences/app.recordist.desktop.plist",
    "~/Library/Saved Application State/app.recordist.desktop.savedState",
    "~/Library/WebKit/app.recordist.desktop",
  ]
end
