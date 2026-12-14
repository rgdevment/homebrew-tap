cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.14.1-rc1"
  sha256 arm:   "351fc5ac65ce023dabaf6e7a3a3a2ce99f8b8cc708e04fb7de7549bcbfa4c247",
         intel: "4fb44405e2ceaecec8de2ecd6653bc2e4bc196779a2bc5773cf0a39d73f67fd2"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.14.1-rc1/copanda-installer-3.14.1-rc1-macos-#{arch}.dmg"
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
