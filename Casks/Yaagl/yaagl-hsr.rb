# Generated from packages/casks/Yaagl/yaagl-hsr.yaml. Edit the YAML and regenerate.

cask "yaagl-hsr" do
  version "0.4.1"
  sha256 "66918b298f6f0fabe264e7b2adf06ee222a6e732f190ecdaf8a4ac735981f09e"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.HSR.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-hsr-pre"

  depends_on :macos

  app "Yaagl HSR.app"

  zap trash: "~/Library/Application Support/Yaagl HSR"
end
