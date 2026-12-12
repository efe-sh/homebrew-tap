cask "efe" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "e8207c6e364c54a34957507e9c1d94f9a800f5f9c85c4f1729f811adb2bdbc07",
         intel: "83401a5ff64e3405fef4597a8580718b77d572693cac69a5e40c11c022a7f417"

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
