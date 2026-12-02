cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.7.0"
  sha256 arm:   "39fd21790a32f431755d8c9f8ee3a1c3f0bf5e2a5fdb100ab186da3226ff361d",
         intel: "9e3e4fefd57a6e64e25b2d2422fb9d5dd27fb3baf55110265a519eeffbf708a9"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.7.0/copanda-installer-3.7.0-macos-#{arch}.dmg"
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
