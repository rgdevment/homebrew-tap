cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.13.0"
  sha256 arm:   "6b2520a4b296f91fd3972be1221ae9a16d9d0e1dbbff69e14082f7985fd4c0a1",
         intel: "fc223a71eb822fa89c4fe0a1f450a0eba08b66a9250d3299cdb5ce7b5d5ab260"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.13.0/copanda-installer-3.13.0-macos-#{arch}.dmg"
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
