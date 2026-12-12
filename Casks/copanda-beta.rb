cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.0-rc1"
  sha256 arm:   "ece16eb5cdebb0f349cfa07001ec6ade7b2dfc01e269b0d11db5b5acb26e87b1",
         intel: "8a3be14265f25f31712a5aed28f79973d436dbae7283fe7f6ee2f3ffb6f14ae9"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.0-rc1/copanda-installer-3.14.0-rc1-macos-#{arch}.dmg"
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
