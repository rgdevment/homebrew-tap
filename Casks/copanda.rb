cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.12.0"
  sha256 arm:   "3a9cf58e041a20f622a7dc2b2ab381c7457f9126f9cb8a326d5ae71bb98f591f",
         intel: "5144618ae64161b1f25255eae3c3335382f2d032f199fb01348326f8e77b7a27"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.12.0/copanda-installer-3.12.0-macos-#{arch}.dmg"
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
