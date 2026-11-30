cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.6.0"
  sha256 arm:   "04bf87764d9a2c860c656d060fffe22bb8c91994bed6c1c117cff2b336817b4a",
         intel: "85f822fe6340baefaeb0a6823374c6194cda54e4e68e22916ffc14c254b01224"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.6.0/copanda-installer-3.6.0-macos-#{arch}.dmg"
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
