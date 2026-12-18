cask "snappy" do
  version "1.1.1"
  sha256 "54b7d49ccaed6f371dc731cd31c458b874d2f1bd5b2efbe1db2c2b7607d986b4"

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
