cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.12.1"
  sha256 arm:   "d74838a25bbc3dcf5bb0290b41b486b3ecebf259bae121790166fe26e6c9da10",
         intel: "d7bd4b5a1e99a7ee555dc2d1427914407d4a305321076c008f0bad664339573c"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.12.1/copanda-installer-3.12.1-macos-#{arch}.dmg"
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
