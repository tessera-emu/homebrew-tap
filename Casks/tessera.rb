cask "tessera" do
  version "0.1.1"
  sha256 "e809015065f24c4befbccadf8592cf3a8b38ac9256d0ef66b2bd2389edbe3c0b"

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
