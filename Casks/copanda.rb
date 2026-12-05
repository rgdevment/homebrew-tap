cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.9.0"
  sha256 arm:   "2eddd7f2e01029864fe7b85c623c7d9c5914953be4f1c5e024d9ab789ccd6969",
         intel: "7c1d5c3a0bf135cfbbb9caff78752b1021ff9f1c0f63393bfaf7c723d5fdd67a"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.9.0/copanda-installer-3.9.0-macos-#{arch}.dmg"
  name "CoPanda"
  name "CopyPaste"
  desc "Clipboard history that stays on your machine"
  homepage "https://www.copanda.app/"

  conflicts_with cask: ["copanda-beta"]
  depends_on macos: :ventura

  app "CoPanda.app"

  uninstall quit: "com.rgdevment.copypaste"

  zap trash: [
    "~/Library/Application Support/CopyPaste",
    "~/Library/Preferences/com.rgdevment.copypaste.plist",
    "~/Library/Saved Application State/com.rgdevment.copypaste.savedState",
  ]

  caveats <<~EOS
    CoPanda was called CopyPaste until 3.2. Coming from it, your history,
    settings and shortcut carry over, and the app is CoPanda in Applications.
  EOS
end
