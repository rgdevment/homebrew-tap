cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.2"
  sha256 arm:   "eef1ebb53cc93aef5205eca9ace6999b884de55f59ee002d77d599bf4dcb3ba6",
         intel: "976d32600314771b995f5f66fd56dde1221a708065e6e779efaa486157c55000"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.2/copanda-installer-3.14.2-macos-#{arch}.dmg"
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
