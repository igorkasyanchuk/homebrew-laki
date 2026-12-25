cask "laki" do
  arch arm: "arm64", intel: "x64"

  version "0.111.0"
  sha256 arm:   "aa2c39b562bb1374e50894576dcf1e1eee49158008b48bb089d7e0cd8e723836",
         intel: "038412c43b6d484e44346b081f8e58b524dd0d53299807c78c55789801c266d4"

  url "https://github.com/igorkasyanchuk/laki-releases/releases/download/v#{version}/Laki-#{version}-#{arch}.dmg"
  name "Laki"
  desc "Runs coding agents side by side, each task in its own git worktree"
  homepage "https://laki.sh"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Laki.app"

  uninstall quit: "dev.laki.app"

  zap trash: [
    "~/Library/Application Support/Laki",
    "~/Library/Preferences/dev.laki.app.plist",
    "~/Library/Saved Application State/dev.laki.app.savedState",
  ]
end
