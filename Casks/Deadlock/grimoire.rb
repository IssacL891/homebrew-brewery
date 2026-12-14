# Generated from packages/casks/Deadlock/grimoire.yaml. Edit the YAML and regenerate.

cask "grimoire" do
  version "1.36.0"
  sha256 "85a40e50c0e1714458cf90c335a0e5dae74678452245c8412fcd945fcdeace67"

  url "https://github.com/Slush97/grimoire/releases/download/v1.36.0/Grimoire-1.36.0-arm64.dmg"
  name "Grimoire"
  desc "Mod manager and companion tool for Deadlock"
  homepage "https://github.com/Slush97/grimoire"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Grimoire.app"
end
