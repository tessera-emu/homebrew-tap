cask "tessera" do
  version "0.2.0"
  sha256 "d6d8996c008efb161d40f5c40471745eb8b853457f8c374221268eeff5f9adaf"

  url "https://github.com/tessera-emu/tessera/releases/download/v#{version}/tessera-#{version}-macos-universal.dmg"
  name "Tessera"
  desc "Game Boy, Game Boy Color and PlayStation emulator"
  homepage "https://tessera-emu.github.io/tessera/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Tessera.app"

  # Tessera isn't notarized by Apple yet, so macOS would refuse to open it the
  # first time. Remove this once it is.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tessera.app"], must_succeed: false
  end

  # Settings and game saves: only `brew uninstall --zap` moves them to the Trash.
  zap trash: [
    "~/Library/Application Support/tessera",
    "~/Library/Caches/io.github.tessera_emu.Tessera",
    "~/Library/Preferences/io.github.tessera_emu.Tessera.plist",
    "~/Library/Saved Application State/io.github.tessera_emu.Tessera.savedState",
  ]
end
