# Generated from packages/casks/Yaagl/yaagl-hsr.yaml. Edit the YAML and regenerate.

cask "yaagl-hsr-pre" do
  version "0.4.1-alpha2"
  sha256 "b6bf211ce658da067b43f35a397530f07fd28209c29aa1b2980a38578fde1c89"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.HSR.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-hsr"

  depends_on :macos

  app "Yaagl HSR.app"

  zap trash: "~/Library/Application Support/Yaagl HSR"
end
