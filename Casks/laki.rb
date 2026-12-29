cask "laki" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.117.0"
    sha256 "a73de7a6ee1630e321d4e45ed524cd04012637ccd1920278769f3ce376e08279"
  end
  on_intel do
    version "0.114.0"
    sha256 "a49c65d155c8ecb6b1e0774981092f47217b8004be41f4f81097fe04870cf399"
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
