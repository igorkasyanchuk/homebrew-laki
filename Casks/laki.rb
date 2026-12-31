cask "laki" do
  arch arm: "arm64", intel: "x64"

  version "0.120.0"
  sha256 arm:   "c0a7379bf6c9b1c30963d837f17fc69a1fc5ce00a97ececfe6ef84c44401a36f",
         intel: "0c4e92f793f612b98ac80fa30638482e1bcd3659948ba429623da71e766acaec"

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
