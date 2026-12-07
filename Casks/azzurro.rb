cask "azzurro" do
  version "0.4.1"
  sha256 "09efe9e7400811f61ce5a86fde270c53ae229b6348f808aba513effdb42cc5fd"

  url "https://github.com/jzbz/azzurro/releases/download/v#{version}/azzurro-v#{version}-macos-universal.zip"
  name "Azzurro"
  desc "Control BluOS players"
  homepage "https://azzurro.blue/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Azzurro.app"

  zap trash: [
    "~/Library/Application Support/azzurro",
    "~/Library/Caches/azzurro",
    "~/Library/Saved Application State/blue.azzurro.Azzurro.savedState",
  ]
end
