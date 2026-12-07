cask "patina" do
  version "0.2.1"
  sha256 "3c018f6f45fdacc1fb438d29b758428a893cd850e0267d98a5d6dfcdb7ab577d"

  url "https://github.com/jzbz/patina/releases/download/v#{version}/patina-v#{version}-macos-universal.zip"
  name "Patina"
  desc "Media player powered by mpv, with Jellyfin and YouTube clients"
  homepage "https://patina.video/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Patina.app"
  binary "#{appdir}/Patina.app/Contents/MacOS/patina"

  zap trash: [
    "~/Library/Application Support/video.patina.Patina",
    "~/Library/Preferences/video.patina.Patina.plist",
    "~/Library/Saved Application State/video.patina.Patina.savedState",
  ]
end
