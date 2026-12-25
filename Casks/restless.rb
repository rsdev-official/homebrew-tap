cask "restless" do
  version "2.1.3"
  sha256 "b88db306aa928571baf71619a08b2480596b68c33868bd36eea267525d7dd266"

  url "https://github.com/rsdev-official/restless/releases/download/v#{version}/Restless.dmg",
      verified: "github.com/rsdev-official/restless/"
  name "Restless"
  desc "Keeps the computer awake, also with the lid closed, and dims the screens"
  homepage "https://www.reliably.software/restless/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Restless.app"

  uninstall quit: "reliablesolutions.Restless"

  zap trash: "~/Library/Preferences/reliablesolutions.Restless.plist"

  caveats <<~EOS
    If you set up staying awake with the lid closed, click Remove in Restless's
    settings before you uninstall it: that takes out its helper.
  EOS
end
