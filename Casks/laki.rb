cask "laki" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.122.0"
    sha256 "e1b35e3f9a8352da968792f4f0936e6041135518d901e9eb56de11d1f56e9532"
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
