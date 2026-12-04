# MacBook setup

A light, high-contrast macOS and Ghostty configuration for coding and terminal work.

## Install

Clone this repository to a permanent location:

```sh
git clone https://github.com/MadanBK1/MacBook-setup.git ~/MacBook-setup
cd ~/MacBook-setup
```

With Homebrew installed:
```sh
brew install eza
brew install --cask font-jetbrains-mono
```

Back up existing configuration before changing it:
```sh
stamp=$(date +%Y%m%d-%H%M%S)
mkdir -p ~/.config/ghostty
[ ! -f ~/.zshrc ] || cp ~/.zshrc ~/.zshrc.backup-$stamp
[ ! -f ~/.config/ghostty/config ] || cp ~/.config/ghostty/config ~/.config/ghostty/config.backup-$stamp
```

Append the Ghostty settings to your active configuration (check whether your installation uses a different config location):
```sh
printf '\n' >> ~/.config/ghostty/config
cat ghostty/config >> ~/.config/ghostty/config
```
Reload Ghostty with Command+Shift+comma.

For Zsh, append a source line once, after existing prompt themes:
```sh
line='source "$HOME/MacBook-setup/zsh/setup.zsh"'
grep -Fxq "$line" ~/.zshrc 2>/dev/null || printf '\n%s\n' "$line" >> ~/.zshrc
source ~/.zshrc
```

## Appearance

| Item | Setting |
|---|---|
| Font | JetBrains Mono Medium, 14 pt |
| Background / foreground | White / black |
| Prompt | Madan, bold black |
| Current directory | Red |
| Folders | Magenta |
| PDF | Orange |
| Python | Black (readable on white) |
| Word | Green |
| ZIP | Yellow |

Actual ANSI shades depend on the Ghostty palette. The prompt label is cosmetic and does not change the account or hostname. For system-wide display preferences see [macos-display.md](macos-display.md).

## Rollback

Restore the timestamped backups to their original paths, or remove the appended settings and source line. Reload Ghostty and open a new shell. If a configuration did not exist before installation, remove only the settings added by this guide. Do not publish your original shell configuration, credentials, or machine-specific mount paths.

The configuration is intended for macOS with Zsh, Ghostty and eza; it has not been tested on every macOS release.
