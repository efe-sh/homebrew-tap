cask "efe" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "7cc97db2d04332eabb985a02e428a1e91475db28c3b44810c5fd183c6f6f228d",
         intel: "7829e5a4d552f7d280b47637100519eaffd91e3e4b9a3e40e0bed5bb8cc00673"

  url "https://download.efe.sh/v#{version}/Efe_#{version}_#{arch}.dmg"
  name "Efe"
  desc "Swarm of coding agents on your computer, driven by voice or text"
  homepage "https://efe.sh/"

  livecheck do
    url "https://download.efe.sh/latest/VERSION"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "Efe.app"
  binary "#{appdir}/Efe.app/Contents/MacOS/efe"
end
