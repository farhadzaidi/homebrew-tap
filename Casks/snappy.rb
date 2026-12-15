cask "snappy" do
  version "1.1.0"
  sha256 "65a184947f0b4fc3422b01010b60868c2fd3aa02917fbb7f9b4d25ad008a9388"

  url "https://github.com/farhadzaidi/snappy/releases/download/v#{version}/Snappy-#{version}-macos-universal.dmg"
  name "Snappy"
  desc "Arrange windows into zones by dragging or with shortcuts"
  homepage "https://farhadzaidi.github.io/snappy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Snappy.app"
  # The snappy command in a terminal, linked into Homebrew's bin folder.
  binary "#{appdir}/Snappy.app/Contents/MacOS/snappy"

  # Quitting brings windows Snappy hid back on screen. Homebrew quits Snappy for upgrades and
  # reinstalls too, and opens it again after an upgrade.
  uninstall quit: [
    "io.github.farhadzaidi.Snappy",
    "io.github.farhadzaidi.Snappy.App",
  ]

  zap trash: [
    "~/Library/Application Support/Snappy",
    "~/Library/Caches/io.github.farhadzaidi.Snappy",
    "~/Library/Caches/io.github.farhadzaidi.Snappy.App",
    "~/Library/HTTPStorages/io.github.farhadzaidi.Snappy.App",
    "~/Library/Logs/Snappy",
    "~/Library/Preferences/io.github.farhadzaidi.Snappy.App.plist",
    "~/Library/Preferences/io.github.farhadzaidi.Snappy.plist",
    "~/Library/Saved Application State/io.github.farhadzaidi.Snappy.App.savedState",
    "~/Library/WebKit/io.github.farhadzaidi.Snappy.App",
  ]
end
