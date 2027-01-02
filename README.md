# macOS Development Setup

A small, reproducible setup for my macOS development environment.

## Fresh Mac Setup

### 1. Update macOS

Install all available macOS updates.

### 2. Install Apple Command Line Tools

```bash
xcode-select --install
```

### 3. Install Homebrew

Install Homebrew from [brew.sh](https://brew.sh). At the end, run the commands it shows under "Next steps", so that the terminal can find `brew`. Then verify:

```bash
brew --version
brew doctor
```

### 4. Install Git and GitHub CLI

```bash
brew install git gh
rehash
```

Authenticate with GitHub:

```bash
gh auth login
```

Configure Git:

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
git config --global core.editor "nvim"
git config --global init.defaultBranch main
gh config set editor nvim
```

### 5. Clone this repo

```bash
cd ~
gh repo clone bhusalc-bipin/config_manager
cd config_manager
```

### 6. Install packages and apps

```bash
brew bundle
brew bundle check
```

Neovim and the branch icon in the prompt need Nerd Font symbols. Rex includes them, so nothing extra is needed there. If icons show as boxes in another terminal, install them:

```bash
brew install --cask font-symbols-only-nerd-font
```

### 7. Link configs

If Homebrew created `~/.zprofile`, move it out of the way first:

```bash
mv ~/.zprofile ~/.zprofile.pre-stow 2>/dev/null || true
```

Then link the configs. `~/.config` must exist first, otherwise `stow` links the whole directory to this repo and other apps save their files here:

```bash
mkdir -p ~/.config
stow zsh nvim Hammerspoon2 hunk
exec zsh -l
```

Once everything works:

```bash
rm -f ~/.zprofile.pre-stow
```

Configs that are not in use are kept in `archive`. To use one again, install the tool first and then link its config (replace `<name>` with the name of its directory):

```bash
cd ~/config_manager/archive
stow -t ~ <name>
```

If it becomes part of the regular setup, move its directory out of `archive` and link it like the others above.

### 8. Install Rust if needed

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path

exec zsh -l
```

Install the Rust language server, which Neovim uses, and the source code of the standard library, which the language server needs:

```bash
rustup component add rust-analyzer rust-src
```

### 9. Finish setup

- Grant Accessibility permission to Hammerspoon.
- Open Neovim once and press `y` to install the plugins. The treesitter parsers install by themselves after that.
