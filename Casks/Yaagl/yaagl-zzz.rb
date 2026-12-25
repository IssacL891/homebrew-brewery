# Generated from packages/casks/Yaagl/yaagl-zzz.yaml. Edit the YAML and regenerate.

cask "yaagl-zzz" do
  version "0.4.1"
  sha256 "c6f69c2391c0473af104f32994bb8ef3683eca8fbc569144f0857b68de60f2f7"

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.ZZZ.app.tar.gz"
  name "Yet Another Anime Game Launcher"
  desc "Launcher for an anime game overseas"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher"

  livecheck do
    url :url
    strategy :git
  end

  conflicts_with cask: "yaagl-zzz-pre"

  depends_on :macos

  app "Yaagl ZZZ.app"

  zap trash: "~/Library/Application Support/Yaagl ZZZ"
end
