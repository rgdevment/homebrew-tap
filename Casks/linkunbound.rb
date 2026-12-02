cask "linkunbound" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.14.0"
  sha256 arm:   "05ba66a25624e4db7063f7077e809fce07aa89bddff6e496379ab168cee1df7d",
         intel: "77b0933ed574c940a8b1dea486d9df79b61b8aef6d06d5c787240088f6c3b760"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.14.0/linkunbound-installer-2.14.0-macos-#{arch}.dmg"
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
