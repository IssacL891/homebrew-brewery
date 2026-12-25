# Generated from packages/casks/Yaagl/yaagl-hsr-os.yaml. Edit the YAML and regenerate.

cask "yaagl-hsr-os" do
  version "0.4.1"
  sha256 "5c7e66cd5fe0544a71ff90c62ef99dd8e7766b2646e54f6220a057faa1d24770"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.HSR.OS.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game overseas"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-hsr-os-pre"

  depends_on :macos

  app "Yaagl HSR OS.app"

  zap trash: "~/Library/Application Support/Yaagl HSR OS"
end
