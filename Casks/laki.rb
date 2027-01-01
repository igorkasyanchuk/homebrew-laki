cask "laki" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.121.0"
    sha256 "dc1d238320c4f064f3c557ab7d337cb91eaaf800fb5fdc471751fadaf1e47b9a"
  end
  on_intel do
    version "0.120.0"
    sha256 "0c4e92f793f612b98ac80fa30638482e1bcd3659948ba429623da71e766acaec"
  end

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
