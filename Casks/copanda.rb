cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.8.0"
  sha256 arm:   "46a354a01f8d32ef614e4dec188b4f6813312d7ef9660ae432fcee0049876e1b",
         intel: "5ee9cea56a95b82a58be186210b7e607518ef500516e6e37c200ac53e5b7b844"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.8.0/copanda-installer-3.8.0-macos-#{arch}.dmg"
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
