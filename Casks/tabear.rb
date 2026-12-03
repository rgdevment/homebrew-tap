cask "tabear" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.15.0"
  sha256 arm:   "8969fbce043f88cf9660361a629aaaab1ad62cd5e6b4f361a6cb6216f7915b2a",
         intel: "bac136208424433790d0bfcf1df65fa508e85fae9baa9275769bba297bd0c9c3"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.15.0/tabear-installer-2.15.0-macos-#{arch}.dmg"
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
