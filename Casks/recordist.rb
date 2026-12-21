cask "recordist" do
  version "1.1.9"
  sha256 "802d99fbf6fe941082fc668d4796391a39b4b8ad0641d5b49493839570d9b80d"

  url "https://recordist.app/get/mac/latest?from=brew"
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
