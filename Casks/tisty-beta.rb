cask "tisty-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.59.0-rc.1"
  sha256 arm:   "6c637cddaf1eb648626d9ab4b9323c4db9c0a191a8a1298f11ef1ae39671a547",
         intel: "aefee0ea9e643eea268658b9914ac68f393ba6daf1426cf42949a6f20b62490b"

  url "https://github.com/rgdevment/Tisty/releases/download/v#{version}/tisty-installer-#{version}-macos-#{arch}.dmg"
  name "Tisty"
  desc "Shared working memory for you and your AI agent, in local Markdown (beta)"
  homepage "https://www.tisty.app/"

  auto_updates true
  conflicts_with cask: "tisty"
  depends_on macos: :ventura

  app "Tisty.app"

  uninstall quit:   "dev.rgdevment.tisty",
            signal: ["TERM", "dev.rgdevment.tisty"]

  # The command line travels inside the app, as the assistant's door.
  # Upgrades run uninstall too, so only zap takes the login item back.
  zap launchctl: "dev.rgdevment.tisty",
      trash:     [
        "~/Library/Application Support/tisty",
        "~/Library/Caches/dev.rgdevment.tisty",
        "~/Library/Caches/tisty",
        "~/Library/HTTPStorages/dev.rgdevment.tisty",
        "~/Library/Preferences/dev.rgdevment.tisty.plist",
        "~/Library/Saved Application State/dev.rgdevment.tisty.savedState",
        "~/Library/WebKit/dev.rgdevment.tisty",
      ]

  caveats do
    next if MacOS.full_version >= "13.3"

    <<~TEXT
      Tisty needs macOS 13.3 or newer, and this Mac has #{MacOS.full_version}.
      Update macOS from System Settings before opening Tisty.
    TEXT
  end
end
