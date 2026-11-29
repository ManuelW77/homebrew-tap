cask "schnittwerk" do
  version "1.0.0"
  sha256 "fa4ad5f1e7c692c2170fefc8c5271d84fd15a5f6ea780da16abced9523e23310"

  url "https://github.com/ManuelW77/Schnittwerk/releases/download/v#{version}/Schnittwerk-#{version}.dmg"
  name "Schnittwerk"
  desc "Design and cut software for Silhouette Cameo plotters"
  homepage "https://github.com/ManuelW77/Schnittwerk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Schnittwerk.app"

  zap trash: [
    "~/Library/Application Support/Schnittwerk",
    "~/Library/Preferences/de.manuelweiser.schnittwerk.plist",
  ]
end
