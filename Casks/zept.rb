cask "zept" do
  version "2.6.2"
  sha256 "0ad13e7baf7decda31071dc903852858ac1102ea93f9e69026d5e47ab60cd40b"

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
