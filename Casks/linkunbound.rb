cask "linkunbound" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.13.0"
  sha256 arm:   "469f19cd9aff7dabbd31a63285c34563155088d0e4e361434aa901a6e4aa2210",
         intel: "5c1422e4d70cfa1a3f9c43b7d845e62278155f25384160592aa84c7feae7b961"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.13.0/linkunbound-installer-2.13.0-macos-#{arch}.dmg"
  name "LinkUnbound"
  desc "Browser picker that asks which browser opens each link"
  homepage "https://www.linkunbound.app"

  auto_updates true

  conflicts_with cask: "linkunbound-beta"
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
