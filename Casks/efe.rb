cask "efe" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "9fa02a6828a9d1baf7c207d4639b78987946fd9645dd1d376ddbcb6323a22232",
         intel: "f47d1c3c8a72be79a731fc28920b242d75e010f3701a1af209f30fcbd09fa7a6"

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
