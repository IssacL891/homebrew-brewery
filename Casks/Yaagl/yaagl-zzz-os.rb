# Generated from packages/casks/Yaagl/yaagl-zzz-os.yaml. Edit the YAML and regenerate.

cask "yaagl-zzz-os" do
  version "0.4.1"
  sha256 "e325aade94325a87434c1cd89b3a7fc8a6ecdf026efaafd88c316301e2dde806"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.ZZZ.OS.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game overseas"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-zzz-os-pre"

  depends_on :macos

  app "Yaagl ZZZ OS.app"

  zap trash: "~/Library/Application Support/Yaagl ZZZ OS"
end
