cask "linkunbound-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.12.1-rc.1"
  sha256 arm:   "9c74f1b215dc51292703c9004ce181f33effc67f6533f1ebaf34d5e91569afdc",
         intel: "eeb3c4de8bd849289d9f5f5b9bfa6cb9137bd703c716b02ca54165c1e1b11308"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.12.1-rc.1/linkunbound-installer-2.12.1-rc.1-macos-#{arch}.dmg"
  name "LinkUnbound"
  desc "Browser picker that asks which browser opens each link (beta)"
  homepage "https://www.linkunbound.app"

  auto_updates true

  conflicts_with cask: "linkunbound"
  depends_on macos: :ventura

  app "LinkUnbound.app"

  uninstall script: {
              executable:   "#{appdir}/LinkUnbound.app/Contents/MacOS/linkunbound-settings",
              args:         ["--unregister"],
              must_succeed: false,
            },
            quit:   "dev.rgdevment.linkunbound"

  zap trash: [
    "~/Library/Application Support/LinkUnbound",
    "~/Library/Preferences/dev.rgdevment.linkunbound.plist",
    "~/Library/Preferences/com.rgdevment.linkunbound.plist",
    "~/Library/Saved Application State/dev.rgdevment.linkunbound.savedState",
    "~/Library/Saved Application State/com.rgdevment.linkunbound.savedState",
  ]
end
