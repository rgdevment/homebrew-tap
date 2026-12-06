cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.10.0"
  sha256 arm:   "85c3fc4965377b191e7e11faf91ebf9203e766aef18ac42b1189eee3e7e7866e",
         intel: "1d4d4ef4159e14910aa0ca4c87533568d1c224230a2821e568bc8c34978209fe"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.10.0/copanda-installer-3.10.0-macos-#{arch}.dmg"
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
