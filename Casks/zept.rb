cask "zept" do
  version "2.5.1"
  sha256 "ab3fe54e2da1f7d56d3649c04b776d9ae2d8fd56287c042e988050ab6db995d7"

  url "https://github.com/rsdev-official/zept/releases/download/v#{version}/Zept_#{version}_aarch64.dmg",
      verified: "github.com/rsdev-official/zept/"
  name "Zept"
  desc "Turns recordings, videos, links and screenshots into text"
  homepage "https://www.reliably.software/zept/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Zept.app"

  zap launchctl: [
        "com.zept.menubar",
        "com.zept.watchfolders.helper",
      ],
      quit:      "com.zept.desktop",
      trash:     [
        "~/Library/Application Support/Zept",
        "~/Library/Caches/com.zept.desktop",
        "~/Library/Caches/zept-speech",
        "~/Library/HTTPStorages/com.zept.desktop",
        "~/Library/Logs/Zept",
        "~/Library/Preferences/com.zept.desktop.plist",
        "~/Library/Saved Application State/com.zept.desktop.savedState",
        "~/Library/WebKit/com.zept.desktop",
      ]
end
