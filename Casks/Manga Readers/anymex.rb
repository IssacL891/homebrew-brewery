# Generated from packages/casks/Manga Readers/anymex.yaml. Edit the YAML and regenerate.

cask "anymex" do
  version "3.2.3"
  sha256 "70ed8ca47fb4a60a4e34b3a9edc468b1bb3cc26aae1b1339d5a4d2b58a6c4b62"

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
