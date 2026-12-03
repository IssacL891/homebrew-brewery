# Generated from packages/casks/Yaagl/yaagl-zzz-os.yaml. Edit the YAML and regenerate.

cask "yaagl-zzz-os-pre" do
  version "0.4.1-alpha2"
  sha256 "45d104db7a1ef16b325eafb95c85547ff9e431824f2ae7f1d85e94a31c78dbfc"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.ZZZ.OS.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game overseas"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-zzz-os"

  depends_on :macos

  app "Yaagl ZZZ OS.app"

  zap trash: "~/Library/Application Support/Yaagl ZZZ OS"
end
