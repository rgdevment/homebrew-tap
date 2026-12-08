cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.12.2"
  sha256 arm:   "4dcaa45066588b44c589aef3b889e59f71c7b7900689b8c8a2d89d81ed312abc",
         intel: "fb42b8512e41c313b2fdcaab23057e1732590a9c1ed28c521bbdf616a27010e0"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.12.2/copanda-installer-3.12.2-macos-#{arch}.dmg"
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
