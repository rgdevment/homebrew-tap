cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.0"
  sha256 arm:   "4645ed1709976d2d0c64f72a5e903bfc64c66a8eb819575d7716fc8b84f94044",
         intel: "7fdd171223eb363f78c9006a4d6d311e58979bc0d0a0b01082093311f883b1e0"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.0/copanda-installer-3.14.0-macos-#{arch}.dmg"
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
