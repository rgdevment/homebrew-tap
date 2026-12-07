cask "tabear" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.17.2"
  sha256 arm:   "dccb8c7d102ddcce48f2a4e2b4a1f52c193fae12c3d92dc1502c5f4e559e459f",
         intel: "69fe52c49a0916f0026a2a446c78f33de5b052b1209fb0c354f427919bf46d35"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.17.2/tabear-installer-2.17.2-macos-#{arch}.dmg"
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
