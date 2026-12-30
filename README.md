# chrystiamjr/homebrew-tap

Official Homebrew tap for [`DiskLedger`](https://github.com/chrystiamjr/DiskLedger).

## Install

```bash
brew install --cask chrystiamjr/tap/diskledger
```

Because community releases are not Apple Developer notarized yet, clear the macOS quarantine attribute on first launch:

```bash
xattr -dr com.apple.quarantine /Applications/DiskLedger.app
```

## Upgrade

```bash
brew upgrade --cask diskledger
```

## Uninstall

```bash
brew uninstall --cask diskledger
```

To also remove app caches, preferences, and `~/.config/diskledger` (preserving `~/.local/state/diskledger` so quarantined files are never deleted silently):

```bash
brew uninstall --cask --zap diskledger
```

---

`Casks/diskledger.rb` is updated automatically with verified SHA-256 checksums on every stable `DiskLedger` release.
