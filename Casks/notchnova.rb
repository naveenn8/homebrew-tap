cask "notchnova" do
  version "0.4.0"
  sha256 "70b7965491ded01b84670393468e7bc6f8246f8560819a4879983190c2e75b12"

  url "https://github.com/naveenn8/notchnova/releases/download/v#{version}/NotchNova-#{version}.dmg",
      verified: "github.com/naveenn8/notchnova/"
  name "NotchNova"
  desc "Dynamic Island for your Mac notch with 80+ tools"
  homepage "https://notchnova.pages.dev"

  livecheck do
    url "https://github.com/naveenn8/notchnova/releases/latest"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "NotchNova.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/NotchNova.app"]
  end

  zap trash: [
    "~/Library/Application Support/NovaNotch",
    "~/Library/LaunchAgents/com.naveen.novanotch.plist",
    "~/Library/Preferences/com.naveen.novanotch.plist",
  ]

  caveats <<~EOS
    NotchNova is not notarized by Apple yet. This cask removes the
    quarantine attribute after install, so the app opens directly.
    If you install from the DMG instead, macOS will block the first
    launch: open it once, close the warning, then go to
    System Settings > Privacy & Security and click Open Anyway.
    Please don't disable Gatekeeper.
  EOS
end
