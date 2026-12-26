cask "laki" do
  arch arm: "arm64", intel: "x64"

  version "0.112.0"
  sha256 arm:   "602a1de8b3c09daf183f4d2a463e59031d2a9f804796a7e45438d8ed95c1d54f",
         intel: "22c85f9f78af7caecc080df5ac9debe6c915d23d959b3922bff4fa256a1b9d42"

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
