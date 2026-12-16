cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.3"
  sha256 arm:   "8e173a62b589aed46652ed547e07b575e6ba219ace0b4edc8cab1e545899ac64",
         intel: "74571b4f355de0ad535a19ce494f800f19437b016835e8b9d2a51480b6ada40c"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.3/copanda-installer-3.14.3-macos-#{arch}.dmg"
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
