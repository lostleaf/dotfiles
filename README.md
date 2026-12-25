# dotfiles

Personal Zsh, Starship, and Vim settings for macOS and Linux workstations
and SSH servers. Ghostty is optional on both macOS and Linux.

## Prerequisites

Use the system package manager for Zsh, Git, Vim, and build tools.
Homebrew manages the interactive CLI tools listed in [Brewfile](Brewfile).

### macOS

Install the Xcode Command Line Tools if needed.

```sh
xcode-select --install
```

### Debian and derivatives (APT)

```sh
sudo apt update
sudo apt install build-essential procps curl file git zsh vim
```

### RHEL and derivatives (DNF)

```sh
sudo dnf group install "Development Tools"
sudo dnf install procps-ng curl file git zsh vim-enhanced
```

## Installation

Install [Homebrew](https://brew.sh/) under your regular user account.
Follow the installer's shell setup instructions so that `brew` works in
the current session. The Zsh configuration checks `/opt/homebrew`,
`/usr/local`, and `/home/linuxbrew/.linuxbrew` on startup.

```sh
git clone https://github.com/lostleaf/dotfiles.git
cd dotfiles
brew bundle
```

Back up any existing settings before copying. Review `~/.env` and
`~/.zshrc.local` first. Interactive Zsh sessions execute both files if
they are readable.

```sh
mkdir -p ~/.config ~/.vim
cp zshrc ~/.zshrc
cp starship.toml ~/.config/starship.toml
cp vimrc ~/.vim/vimrc
exec zsh
```

`exec zsh` switches the current session. To use Zsh on future logins,
run `chsh -s "$(command -v zsh)"` if your system supports it and the
shell is listed in `/etc/shells`.

## Shell and editor

- Zsh shares history across sessions. Type a prefix and press Up or Down
  to search. Run `d` to list recent directories and `cd -1` to revisit the previous one.
- With eza installed, use `l`, `ll`, `lt`, and `lt2`. Without eza, `l` and `ll` use ls.
- Starship uses a Gruvbox Dark prompt and shows the hostname locally and over SSH.
  Install a Nerd Font on the machine running the terminal emulator.
  If Starship is missing, Zsh shows the user, host, and working directory.
- Vim uses the desert color scheme. When the bundled comment package
  is available, use `gcc` to toggle a line comment or `gc` with a motion.

## Local configuration

Keep these optional files outside the repository. Only source files you trust.

- `~/.env` loads after PATH setup. Use shell-compatible exports such as
  `export DATA_ROOT="$HOME/data"`. Child processes inherit exported values.
  Keep service credentials in the service's own environment.
- `~/.zshrc.local` loads after the prompt and before syntax highlighting.
  Use it for host-specific aliases, functions, and overrides.

## Ghostty (optional)

Use the same [configuration](config.ghostty) with Ghostty 1.4 or newer on
macOS and Linux. It uses Selenized Black and keeps the native keyboard
shortcuts on each platform. Skip this section on SSH servers.

Install JetBrainsMono Nerd Font Mono and Noto Sans Mono CJK SC on the
machine running Ghostty. Homebrew provides the first font. For Chinese
text, install the [Noto CJK fonts](https://github.com/notofonts/noto-cjk)
or use your distribution's Noto CJK package.

```sh
brew install --cask font-jetbrains-mono-nerd-font
mkdir -p ~/.config/ghostty
cp config.ghostty ~/.config/ghostty/config.ghostty
```

On macOS, check `~/Library/Application Support/com.mitchellh.ghostty/`
for existing settings that may override the shared configuration.

### Per-machine overrides

The shared font size is 12 pt. To use 14 pt on a MacBook, for example,
add this line to `~/.config/ghostty/config.local.ghostty` and reload Ghostty.

```ini
font-size = 14
```

Ghostty loads this optional file last. Leave it out to use the shared
settings. Copying the shared configuration again preserves local overrides.

## License

This project is licensed under the MIT + NO CLAUDE License (MITNC-1.0). See `LICENSE` for details.
