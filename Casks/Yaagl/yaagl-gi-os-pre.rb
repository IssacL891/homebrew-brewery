# Generated from packages/casks/Yaagl/yaagl-gi-os.yaml. Edit the YAML and regenerate.

cask "yaagl-gi-os-pre" do
  version "0.4.1-alpha2"
  sha256 "c0e33e5ee02dca15c182a50fb131291eb2327a15a382d4e3daf1910597120f87"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.OS.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game overseas"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-gi-os"

  depends_on :macos

  app "Yaagl OS.app"

  zap trash: "~/Library/Application Support/Yaagl OS"
end
