cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.15.0"
  sha256 arm:   "d9e5eaaabf6ac15e707739fa5c96299d390e23967d4960e445217dad64320055",
         intel: "5523acbb3e44c72542c5408f66312d172c88d1cc4ffd2d2c6f3783d7319cf4e0"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.15.0/copanda-installer-3.15.0-macos-#{arch}.dmg"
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
