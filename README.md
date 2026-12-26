# Renaski Homebrew Tap

Official Homebrew tap for [Renaski](https://github.com/kereneyal/renaski) Desktop on macOS (Apple Silicon `arm64` and Intel `x64`).

## Install

```bash
brew install --cask kereneyal/tap/renaski
```

> Modern Homebrew may prompt once to trust a third-party tap before loading the cask.

## Upgrade

```bash
brew upgrade --cask renaski
```

## Uninstall

Remove `Renaski.app` while preserving your local desktop data (`~/Library/Application Support/Renaski Desktop`) and macOS Keychain items (`Renaski-Desktop`):

```bash
brew uninstall --cask renaski
```

To also remove desktop application support data, caches, preferences, and saved state (configured via `zap trash:` in `Casks/renaski.rb`):

```bash
brew uninstall --cask --zap renaski
```

## Manual Download

Signed and Apple-notarized DMGs are also available directly from [GitHub Releases](https://github.com/kereneyal/renaski/releases).
