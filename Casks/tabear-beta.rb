cask "tabear-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.19.0-rc.2"
  sha256 arm:   "d7e8ba4f66fbca92b3f6d0f54f72e8c11b76ca89261fa5ee3c34340135194fec",
         intel: "01e79a89867e1a1c8e77e6ede8913d8c0e9e5ca17f9e015009061ccd81835373"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.19.0-rc.2/tabear-installer-2.19.0-rc.2-macos-#{arch}.dmg"
  name "Tabear"
  name "LinkUnbound"
  desc "Browser picker that asks which browser opens each link (beta)"
  homepage "https://www.tabear.app"

  auto_updates true
  conflicts_with cask: ["tabear"]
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
      brew reinstall --cask tabear-beta
    The first upgrade from LinkUnbound may hand the default browser back to
    Safari; set tabear as the default again and later upgrades keep it.
  EOS
end
