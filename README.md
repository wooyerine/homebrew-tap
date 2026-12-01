# wooyerine/homebrew-tap

Homebrew tap for [픽고동 (Pikgodong)](https://github.com/wooyerine/pikgodong).

```bash
brew tap wooyerine/tap
brew trust wooyerine/tap
brew install --cask pikgodong
```

The cask was called `desktop-pet` before v2.6.0; existing installs are migrated
by `cask_renames.json`.

The cask is updated automatically by `scripts/update-cask.sh` in the
pikgodong repo on every release.
