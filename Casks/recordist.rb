cask "recordist" do
  version "0.3.15"
  sha256 "dde2ba33ce3db6ee8bd53b3646035928b34f5b4f4a7a818a0020d4a2e018659f"

  url "https://recordist.app/get/mac/v/Recordist_#{version}_aarch64.dmg?from=brew"
  name "Recordist"
  desc "Records and transcribes calls on your computer and writes the notes"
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

  zap trash: [
    "~/Library/Application Support/app.recordist.desktop",
    "~/Library/Caches/app.recordist.desktop",
    "~/Library/Preferences/app.recordist.desktop.plist",
    "~/Library/Saved Application State/app.recordist.desktop.savedState",
    "~/Library/WebKit/app.recordist.desktop",
  ]
end
