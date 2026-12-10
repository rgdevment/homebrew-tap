cask "tabear" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.19.0"
  sha256 arm:   "45ec5827cb6f63ec2e85cd0bd9efdd256fa559f0db23560e4641271124bc6f5f",
         intel: "40bfa783dd6a01c1a80917313ce3d970d08ff2dca7dd10961224021059d893b0"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.19.0/tabear-installer-2.19.0-macos-#{arch}.dmg"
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
