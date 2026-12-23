# Tessera's Homebrew tap

[Tessera](https://tessera-emu.github.io/tessera/) for macOS, through
[Homebrew](https://brew.sh):

```sh
brew tap tessera-emu/tap
brew trust tessera-emu/tap
brew install --cask tessera
```

Homebrew 6 and later asks you to trust a tap once, as a tap is code that runs
on your Mac. Tessera isn't notarized by Apple yet, so the cask also clears the
mark that would make macOS refuse to open it.

- **Update:** `brew upgrade --cask tessera`. A new release gets here within 6
  hours or so.
- **Uninstall:** `brew uninstall --cask tessera` keeps your settings and saves.
  With `--zap`, they go to the Trash too.

Report problems in [Tessera's issues](https://github.com/tessera-emu/tessera/issues).
