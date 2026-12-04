cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.8.1"
  sha256 arm:   "7986651851945d173d7b4b5a7417ebdcc236e5680d1edf1228722b4d7efc1f04",
         intel: "16aaa4b0648cd606ad244671cb31e1549bcce652372d0eb19939f72b106f8a13"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.8.1/copanda-installer-3.8.1-macos-#{arch}.dmg"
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
