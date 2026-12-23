# Homebrew tap for querydo

[querydo](https://github.com/thangstevebh/querydo) is a database client for PostgreSQL, MySQL, MariaDB, SQL Server, SQLite and Qdrant. This tap installs the app and the command line tool `qd` on a Mac, Intel or Apple silicon.

```sh
brew install --cask thangstevebh/tap/querydo
```

## The first start

macOS stops querydo and `qd` until you allow them, and again after each upgrade. `qd` seems to hang until you answer the question that macOS shows. There are two ways to allow them:

- Open querydo once, then choose Open Anyway in System Settings › Privacy & Security.
- Or remove the mark that macOS puts on downloaded files:

  ```sh
  xattr -dr com.apple.quarantine /Applications/querydo.app
  ```

## Upgrade and uninstall

```sh
brew upgrade --cask querydo
brew uninstall --cask querydo              # keeps your connections, queries and history
brew uninstall --zap --cask querydo        # moves them to the Trash as well
```

Passwords stay in the Keychain in both cases.

If you linked `qd` by hand before, remove that link first: `sudo rm /usr/local/bin/qd`.

Problems with the app or with this tap: [querydo issues](https://github.com/thangstevebh/querydo/issues).
