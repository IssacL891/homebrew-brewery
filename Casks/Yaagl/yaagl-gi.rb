# Generated from packages/casks/Yaagl/yaagl-gi.yaml. Edit the YAML and regenerate.

cask "yaagl-gi" do
  version "0.4.1"
  sha256 "4fe4cec6762f8c1c7b2774e88994f6aa5d1852fff6c9d8c148602ba2580417d9"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-gi-pre"

  depends_on :macos

  app "Yaagl.app"

  zap trash: "~/Library/Application Support/Yaagl"
end
