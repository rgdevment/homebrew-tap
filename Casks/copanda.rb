cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.12.3"
  sha256 arm:   "37912d6ff49f1f0a94b096b32dfc26ff10c8d516fb38992bf1360f38b6d845c8",
         intel: "471bf95ad0a3ad1e77978a7c6baadea8628542c84c2cdd8313487addafeb28c5"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.12.3/copanda-installer-3.12.3-macos-#{arch}.dmg"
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
