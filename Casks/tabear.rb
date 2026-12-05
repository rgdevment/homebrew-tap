cask "tabear" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.17.0"
  sha256 arm:   "5472f107ee6ff3c1219d8d31a3014d257c280f2340465d0f0b3bf2dd8a768427",
         intel: "b83ed9986b49b36c921bcfcb638b5abac9a7f41148fa42fd810abd2eaa3145e0"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.17.0/tabear-installer-2.17.0-macos-#{arch}.dmg"
  name "Tabear"
  name "LinkUnbound"
  desc "Browser picker that asks which browser opens each link"
  homepage "https://www.tabear.app"

  auto_updates true
  conflicts_with cask: ["tabear-beta"]
  depends_on macos: :ventura

  app "tabear.app"

  uninstall quit: "dev.rgdevment.linkunbound"

  zap script: {
        executable:   "#{appdir}/tabear.app/Contents/MacOS/linkunbound-settings",
        args:         ["--unregister"],
        must_succeed: false,
      },
      trash:  [
        "~/Library/Application Support/LinkUnbound",
        "~/Library/Preferences/com.rgdevment.linkunbound.plist",
        "~/Library/Preferences/dev.rgdevment.linkunbound.plist",
        "~/Library/Saved Application State/com.rgdevment.linkunbound.savedState",
        "~/Library/Saved Application State/dev.rgdevment.linkunbound.savedState",
      ]

  caveats <<~EOS
    tabear was previously called LinkUnbound. Your browsers, rules and settings
    carry over.
    If Applications still shows LinkUnbound.app, replace it with:
      brew reinstall --cask tabear
    The first upgrade from LinkUnbound may hand the default browser back to
    Safari; set tabear as the default again and later upgrades keep it.
  EOS
end
