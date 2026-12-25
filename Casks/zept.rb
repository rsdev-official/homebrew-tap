cask "zept" do
  version "2.1.1"
  sha256 "41f252b58d32f61caf167bfd4f8ce505c752eed75e4019ded0118ff0020a441b"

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
