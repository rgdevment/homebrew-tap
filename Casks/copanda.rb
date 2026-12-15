cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.1"
  sha256 arm:   "2be0bd82add6a231e089880eadba58e2406397f19921c2d95c1205a68eac68a0",
         intel: "ced3b5413070c57ce6b5446c0c8f90e6e24bebc15e9b6ddb1401b89036cbc538"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.1/copanda-installer-3.14.1-macos-#{arch}.dmg"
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
