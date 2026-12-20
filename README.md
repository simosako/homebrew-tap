# simosako/homebrew-tap

Official Homebrew tap for [zeropane](https://github.com/simosako/zeropane) and related macOS tools.

## Install zeropane

```bash
brew install --cask simosako/tap/zeropane
```

## Upgrade

```bash
brew upgrade --cask zeropane
```

## Uninstall

```bash
brew uninstall --cask zeropane
# Or also remove saved preferences and bookmarks:
brew uninstall --cask --zap zeropane
```

## Gatekeeper / Unsigned Build Notice

`zeropane` is currently distributed with an ad-hoc code signature (without paid Apple Developer notarization). To avoid requiring manual `xattr` commands on every install or upgrade, `Casks/zeropane.rb` verifies the release `.dmg` SHA-256 checksum and clears `com.apple.quarantine` from `zeropane.app` in its `postflight_steps` hook.
