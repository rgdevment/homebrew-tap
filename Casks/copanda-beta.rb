cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.10.0-rc2"
  sha256 arm:   "77b39cba842441df72e05eb3791c423ce349592a8c3dc67a7cbed03cf01ade6f",
         intel: "1a17676b91495d576b3863d01ddfdd510f907ea27c95798bf975b13bc6604ac3"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.10.0-rc2/copanda-installer-3.10.0-rc2-macos-#{arch}.dmg"
  name "CoPanda"
  name "CopyPaste"
  desc "Clipboard history that stays on your machine (beta)"
  homepage "https://www.copanda.app/"

  conflicts_with cask: ["copanda"]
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
