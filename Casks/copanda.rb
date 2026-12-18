cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.4"
  sha256 arm:   "4538b3b7145ee423672c35de3ce97d3ad2a28adf7cd6f1a4becac576a5edb1ea",
         intel: "619df6225086ab177e58b3e135094c10c79e7dd047ee02fbd35115de3aa10e51"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.4/copanda-installer-3.14.4-macos-#{arch}.dmg"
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
