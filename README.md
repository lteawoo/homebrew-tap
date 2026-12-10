# homebrew-tap

Personal Homebrew tap for macOS apps by [@lteawoo](https://github.com/lteawoo).

## Install

### taeu-recorder

```bash
brew install --cask lteawoo/tap/taeu-recorder
```

### TokenMeter

```bash
brew install --cask lteawoo/tap/tokenmeter
```

> **Note on macOS Gatekeeper**: Unsigned/unnotarized builds clear the `com.apple.quarantine` attribute during cask `postflight_steps` so each app can launch directly after install or upgrade.
