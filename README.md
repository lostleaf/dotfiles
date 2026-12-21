# dotfiles

Personal dotfiles for zsh, Starship, Vim, and Ghostty.

## Contents

- `zshrc` → `~/.zshrc`: shell history, completion, autosuggestions, syntax highlighting, fzf, zoxide, and eza aliases.
- `starship.toml` → `~/.config/starship.toml`: a Gruvbox Dark prompt with Nerd Font icons.
- `vimrc` → `~/.vim/vimrc`: file type detection, encoding detection, search, indentation, commenting, and the desert color scheme.
- `config.ghostty` → `~/.config/ghostty/config.ghostty`: Selenized Black, JetBrainsMono Nerd Font Mono with Chinese fallback, and Linux keybindings.

## Requirements

- zsh
- Git
- Ghostty 1.4 or newer
- GNU coreutils
- Homebrew
- Vim with the bundled `comment` package
- A Nerd Font for the Starship icons; JetBrainsMono Nerd Font Mono is recommended
- Noto Sans Mono CJK SC for Chinese font fallback in Ghostty

Install the shell tools with Homebrew:

```bash
brew install \
  coreutils \
  zsh-completions zsh-autosuggestions zsh-syntax-highlighting \
  fzf fd zoxide eza starship
```

Install the recommended font:

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

On Linux, refresh the font cache:

```bash
fc-cache -f
```

Select `JetBrainsMono Nerd Font Mono` in your terminal preferences.

## Installation

Clone the repository:

```bash
git clone git@github.com:lostleaf/dotfiles.git
cd dotfiles
```

Copy each file to its target path:

```bash
cp zshrc ~/.zshrc

mkdir -p ~/.config
cp starship.toml ~/.config/starship.toml

mkdir -p ~/.vim
cp vimrc ~/.vim/vimrc

mkdir -p ~/.config/ghostty
cp config.ghostty ~/.config/ghostty/config.ghostty
```

Start a new zsh session:

```bash
exec zsh
```

## License

This project is licensed under the MIT + NO CLAUDE License (MITNC-1.0). See `LICENSE` for details.
