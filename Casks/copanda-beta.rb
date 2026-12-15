cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.1-rc2"
  sha256 arm:   "300552dcc964718491aafcbcc15dec0f5902556b4c2b0afc55d6c3dacdf9d65d",
         intel: "a6d96e13420d839fc4b02b5e7797b0be7df708c6cc189489718fb2f1b6a2a02d"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.1-rc2/copanda-installer-3.14.1-rc2-macos-#{arch}.dmg"
  name "CoPanda"
  name "CopyPaste"
  desc "Clipboard history that stays on your machine (beta)"
  homepage "https://www.copanda.app/"

  conflicts_with cask: ["copanda"]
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
