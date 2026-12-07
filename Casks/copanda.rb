cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.11.0"
  sha256 arm:   "f9b45fd3d6cda84104b18274d18c32fc46a2f87d489eb83711524df299fccad4",
         intel: "d1e50e4a31071dce80427e44aa78ab0987678076995c8c7b8742f427705fe489"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.11.0/copanda-installer-3.11.0-macos-#{arch}.dmg"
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
