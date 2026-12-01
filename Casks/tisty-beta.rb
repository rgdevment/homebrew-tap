cask "tisty-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.52.0-rc.1"
  sha256 arm:   "8bd164eecb0169d143f0728dcf1f2e26ae425f36b4665e55f88350268aee7cd5",
         intel: "f59117349c79d766cdaf9e37eaf40ebfe8f65791d365be538cb8957811f6c4e4"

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
