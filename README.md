# Homebrew tap for Pewit

[Pewit](https://github.com/irfanfaiz25/pewit) is a quiet macOS companion that lives in the notch: todos, notes, docs, reminders and a screen text/QR reader.

```sh
brew install --cask irfanfaiz25/pewit/pewit
brew upgrade --cask pewit        # when there is a new version
brew uninstall --cask pewit      # add --zap to remove the app data too (not your docs folder)
```

Requires macOS 14 (Sonoma) or later and Apple silicon.

The cask is made from a release with `scripts/make-cask.sh X.Y.Z` in the Pewit repository (it reads the SHA-256 file of the release). Pewit is not yet signed with an Apple Developer ID, so the cask removes the macOS quarantine flag after installing; the checksum in the cask is what proves the download is the release.

Privacy: [docs/PRIVACY.md](https://github.com/irfanfaiz25/pewit/blob/main/docs/PRIVACY.md).
