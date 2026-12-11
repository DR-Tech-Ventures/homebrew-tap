cask "icloud-gui" do
  version "1.7.1"
  sha256 "d521430354b44d45d33dfd8008a5251e7ca4ffa5acd196ab7f7fd599ffd8f387"

  # A byte-identical copy of iCloud-GUI.dmg (same sha256), uploaded by ship.sh. GitHub
  # counts downloads per file, so this file's count is Homebrew installs. Releases before
  # 1.7 have no copy, which only matters for `brew install` of an old version.
  url "https://github.com/DR-Tech-Ventures/icloud-gui/releases/download/v#{version}/iCloud-GUI-brew.dmg"
  name "iCloud GUI"
  desc "Downloads iCloud Photos originals to a local folder or NAS"
  homepage "https://github.com/DR-Tech-Ventures/icloud-gui"

  livecheck do
    url :url
    strategy :github_latest
  end

  # 1.4 raised the minimum from macOS 26. `:golden_gate` is Homebrew's own symbol for
  # macOS 27, read out of MacOSVersion::SYMBOLS rather than taken from the marketing
  # name -- the two have disagreed before.
  #
  # A bare symbol is a MINIMUM, not an exact match: `depends_on macos=` parses its
  # argument with `comparator: ">="`. So this stays correct on macOS 28 without being
  # touched. The older `">= :golden_gate"` spelling means the same thing but is
  # deprecated, and warns on every install.
  depends_on macos: :golden_gate

  app "iCloud GUI.app"

  # Preferences and window state, and nothing else.
  #
  # DELIBERATELY ABSENT: the index (.icloudgui-index.tsv) and run log
  # (.icloudgui-log.txt) that the app writes into whichever destination folder the user
  # picked. That folder holds their downloaded photos -- it IS the backup, it lives
  # wherever they chose, and `brew zap` has no business going near it. Losing the index
  # on its own is survivable, since the app falls back to matching filenames, but it is
  # still the user's data in the user's folder.
  zap trash: [
    "~/Library/Preferences/com.drtechventures.icloudgui.plist",
    "~/Library/Saved Application State/com.drtechventures.icloudgui.savedState",
  ]
end
