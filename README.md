# Homebrew tap for querydo

[querydo](https://github.com/thangstevebh/querydo) is a database client for PostgreSQL, MySQL, MariaDB, SQL Server, SQLite and Qdrant. This tap installs the app and the command line tool `qd` on a Mac, Intel or Apple silicon.

```sh
brew install --cask thangstevebh/tap/querydo
```

## The first start

macOS stops querydo and `qd` until you allow them, and again after each upgrade. Run this right after installing, before you open querydo:

```sh
xattr -dr com.apple.quarantine /Applications/querydo.app
```

It removes the mark that macOS puts on downloaded files. Without it, macOS says that it could not verify querydo, and `qd` seems to hang until you answer:

1. Choose **Done**, not Move to Trash.
2. Open System Settings › Privacy & Security, scroll down and choose **Open Anyway**. This command opens the page:

   ```sh
   open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Security"
   ```

If querydo went to the Trash, `brew reinstall --cask querydo` brings it back. Your connections, queries and history are kept in another folder.

## Upgrade and uninstall

```sh
brew upgrade --cask querydo
brew uninstall --cask querydo              # keeps your connections, queries and history
brew uninstall --zap --cask querydo        # moves them to the Trash as well
```

Passwords stay in the Keychain in both cases.

If you linked `qd` by hand before, remove that link first: `sudo rm /usr/local/bin/qd`.

Problems with the app or with this tap: [querydo issues](https://github.com/thangstevebh/querydo/issues).
