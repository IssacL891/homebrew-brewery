# Generated from packages/casks/Yaagl/yaagl-gi.yaml. Edit the YAML and regenerate.

cask "yaagl-gi-pre" do
  version "0.4.1-alpha2"
  sha256 "142636f5cff474b797df6986e7ea08ee980c98ddcab5af8970e362e92f91e244"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-gi"

  depends_on :macos

  app "Yaagl.app"

  zap trash: "~/Library/Application Support/Yaagl"
end
