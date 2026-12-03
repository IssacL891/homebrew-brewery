# Generated from packages/casks/Yaagl/yaagl-hsr-os.yaml. Edit the YAML and regenerate.

cask "yaagl-hsr-os-pre" do
  version "0.4.1-alpha2"
  sha256 "497bf5c6ce62356bab4b541139c3ec0565e53d5fdc7a24281ca1420194a811fc"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.HSR.OS.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game overseas"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-hsr-os"

  depends_on :macos

  app "Yaagl HSR OS.app"

  zap trash: "~/Library/Application Support/Yaagl HSR OS"
end
