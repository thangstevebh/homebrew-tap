cask "querydo" do
  version "0.1.0"
  sha256 "668ae76e8e662f2229c87c5a6668d308ccde0cb88c6542520dec5a50d6f82439"

  url "https://github.com/thangstevebh/querydo/releases/download/v#{version}/querydo-#{version}-macos.zip"
  name "querydo"
  desc "Database client for PostgreSQL, MySQL, MariaDB, SQL Server, SQLite and Qdrant"
  homepage "https://github.com/thangstevebh/querydo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "querydo.app"
  binary "#{appdir}/querydo.app/Contents/MacOS/qd"

  zap trash: [
    "~/Library/Application Support/querydo",
    "~/Library/Preferences/io.github.thangstevebh.querydo.plist",
  ]

  caveats <<~EOS
    Run this once, and again after each upgrade, so that macOS opens querydo:
      xattr -dr com.apple.quarantine #{appdir}/querydo.app
    If macOS says it could not verify querydo, choose Done, not Move to Trash.
    Then choose Open Anyway in System Settings > Privacy & Security. To open
    that page:
      open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Security"
  EOS
end
