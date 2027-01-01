# Generated from packages/casks/Godot/godot-launcher.yaml. Edit the YAML and regenerate.

cask "godot-launcher" do
  version "1.14.1"
  sha256 "1f550d47af401016a62a1e617ce70bb5a6881bc2176bb951ac05e3735304c80a"

  url "https://github.com/godotlauncher/launcher/releases/download/v#{version}/Godot_Launcher-#{version}-mac_universal.dmg"
  name "godot-launcher"
  desc "Open-source launcher for Godot game development"
  homepage "https://github.com/godotlauncher/launcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Godot Launcher.app"
end
