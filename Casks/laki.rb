cask "laki" do
  arch arm: "arm64", intel: "x64"

  version "0.113.0"
  sha256 arm:   "e560318b59295eaa679d590831ce6201b54e3eb9cbd0391ea2f1512168ae7680",
         intel: "41b728da1c750f87642c97631c4616a50f57118589f1bed9bd9600b151a58cb9"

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
