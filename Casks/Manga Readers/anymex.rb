# Generated from packages/casks/Manga Readers/anymex.yaml. Edit the YAML and regenerate.

cask "anymex" do
  version "3.2.4"
  sha256 "cbf40cdff82ab3368ea96e98170100e898d8d2f15b83693b1d62cf1839968246"

  url "https://github.com/RyanYuuki/AnymeX/releases/download/v#{version}/AnymeX.dmg"
  name "AnymeX"
  desc "Multiservice tracking client for anime and managa progress"
  homepage "https://github.com/RyanYuuki/AnymeX"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "AnymeX.app"
end
