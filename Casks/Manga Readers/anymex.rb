# Generated from packages/casks/Manga Readers/anymex.yaml. Edit the YAML and regenerate.

cask "anymex" do
  version "3.2.2"
  sha256 "02f3441e23c09e95df7a3828c58d17a92aba5e60a94de8381130d384874e6c06"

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
