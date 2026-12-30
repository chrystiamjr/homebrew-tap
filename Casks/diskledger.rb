cask "diskledger" do
  version "0.3.0"
  sha256 "299d8b2f90dc98f7f1bfc360f6dd2cfe0412ae6cdb3df1fde96441d39cfd6d53"

  url "https://github.com/chrystiamjr/DiskLedger/releases/download/v#{version}/DiskLedger-v#{version}-macos-universal.zip"
  name "DiskLedger"
  desc "Safe storage diagnostics and two-stage reversible quarantine"
  homepage "https://github.com/chrystiamjr/DiskLedger"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "DiskLedger.app"

  zap trash: [
    "~/.config/diskledger",
    "~/Library/Caches/com.wails.DiskLedger",
    "~/Library/Preferences/com.wails.DiskLedger.plist",
    "~/Library/WebKit/com.wails.DiskLedger",
  ]

  caveats <<~EOS
    DiskLedger is not notarized with an Apple Developer ID yet.
    On first launch, clear the macOS quarantine attribute:
      xattr -dr com.apple.quarantine /Applications/DiskLedger.app

    Your reversible quarantine directory (~/.local/state/diskledger) is
    intentionally preserved by `brew uninstall --zap` so staged files
    are never deleted silently.
  EOS
end
