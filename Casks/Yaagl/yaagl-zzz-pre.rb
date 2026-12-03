# Generated from packages/casks/Yaagl/yaagl-zzz.yaml. Edit the YAML and regenerate.

cask "yaagl-zzz-pre" do
  version "0.4.1-alpha2"
  sha256 "64c883464916a3e9fa21d22b1980882dcfa7654a55f1d8277d433790e1e52fe6"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.ZZZ.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game overseas"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-zzz"

  depends_on :macos

  app "Yaagl ZZZ.app"

  zap trash: "~/Library/Application Support/Yaagl ZZZ"
end
