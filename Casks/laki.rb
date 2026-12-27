cask "laki" do
  arch arm: "arm64", intel: "x64"

  version "0.114.0"
  sha256 arm:   "c69e405618677843093a1706865ec8d41833a6ff27e7c464e5ff9ab12fecc7e0",
         intel: "a49c65d155c8ecb6b1e0774981092f47217b8004be41f4f81097fe04870cf399"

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
