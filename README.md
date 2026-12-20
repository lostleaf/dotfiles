# dotfiles

Personal dotfiles for zsh, Starship, and Vim on Linux.

## Contents

- `.zshrc`: shell history, completion, autosuggestions, syntax highlighting, fzf, zoxide, and eza aliases.
- `.config/starship.toml`: a Gruvbox Dark prompt with Nerd Font icons.
- `.vim/vimrc`: file type detection, encoding detection, search, indentation, commenting, and the desert color scheme.

## Requirements

- zsh
- Git
- GNU coreutils
- Linuxbrew
- Vim with the bundled `comment` package
- A Nerd Font for the Starship icons; JetBrainsMono Nerd Font Mono is recommended

Install the shell tools with Linuxbrew:

```bash
brew install \
  zsh-completions zsh-autosuggestions zsh-syntax-highlighting \
  fzf fd zoxide eza starship
```

Install the recommended font:

```bash
brew install --cask font-jetbrains-mono-nerd-font
fc-cache -f
```

Select `JetBrainsMono Nerd Font Mono` in your terminal preferences.

## Installation

Clone the repository:

```bash
git clone git@github.com:lostleaf/dotfiles.git
cd dotfiles
```

Copy the configuration files to their expected locations:

```bash
install -D -m 0644 .zshrc ~/.zshrc
install -D -m 0644 .config/starship.toml ~/.config/starship.toml
install -D -m 0644 .vim/vimrc ~/.vim/vimrc
```

Start a new zsh session:

```bash
exec zsh
```

## License

This project is licensed under the MIT License. See `LICENSE` for details.
