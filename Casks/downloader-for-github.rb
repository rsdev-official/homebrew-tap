cask "downloader-for-github" do
  version "2.0.0"
  sha256 "dffc98eb5e2133648ca93600a640243de051e26c5ba0c786fcaa3dc9c97e8835"

  url "https://github.com/rsdev-official/downloader-for-github/releases/download/v#{version}/Downloader-for-GitHub.dmg",
      verified: "github.com/rsdev-official/downloader-for-github/"
  name "Downloader for GitHub"
  desc "Safari extension that downloads folders and files from GitHub as one ZIP"
  homepage "https://www.reliably.software/github-downloader/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Downloader for GitHub.app"

  uninstall quit: "software.reliably.github-downloader"

  caveats <<~EOS
    Open the app once, click Open Safari Settings and tick Downloader for GitHub.
  EOS
end
