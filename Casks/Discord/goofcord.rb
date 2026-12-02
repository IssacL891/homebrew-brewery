# Generated from packages/casks/Discord/goofcord.yaml. Edit the YAML and regenerate.

cask "goofcord" do
  version "2.3.2"
  sha256 "c184b0ee16e32f49477f83e129e339e28edf774a3085ccc2a52bdd676c12f65b"

  url "https://github.com/Milkshiift/GoofCord/releases/download/v#{version}/GoofCord-#{version}-mac-arm64.dmg"
  name "Goofcord"
  desc "Modified version of Discord with privacy enhancements"
  homepage "https://github.com/Milkshiift/GoofCord"

  livecheck do
    url :url
    strategy :git
  end

  depends_on :macos

  app "Goofcord.app"

  zap trash: "~/Library/Application Support/Goofcord"
end
