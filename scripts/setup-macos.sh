#!/usr/bin/env bash
#
# Bootstrap a macOS iTerm2 developer terminal.
# Core setup is repeatable and preserves the user's existing ~/.zshrc.
#
set -euo pipefail

WITH_AI_TOOLS=0
for arg in "$@"; do
  case "$arg" in
    --with-ai-tools) WITH_AI_TOOLS=1 ;;
    -h|--help)
      echo "Usage: $0 [--with-ai-tools]"
      echo "Installs iTerm2, Starship, btop, and iTerm2 Zsh Shell Integration."
      echo "Pass --with-ai-tools to also install Codex, Claude Code, and Copilot CLI."
      exit 0
      ;;
    *)
      echo "Unknown argument: $arg" >&2
      exit 2
      ;;
  esac
done

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This script supports macOS only." >&2
  exit 1
fi

if ! xcode-select -p >/dev/null 2>&1; then
  echo "Xcode Command Line Tools are required. Starting the installer..."
  xcode-select --install || true
  echo "Finish the installation, then run this script again."
  exit 0
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
else
  echo "Homebrew was not found in /opt/homebrew or /usr/local." >&2
  exit 1
fi

brew update
brew install starship btop
brew install --cask iterm2

if [[ "$WITH_AI_TOOLS" -eq 1 ]]; then
  echo "Installing optional AI CLIs..."
  # Use vendor-supported installers for the AI CLIs instead of assuming
  # their distribution channel remains a Homebrew cask.
  if ! command -v codex >/dev/null 2>&1; then
    curl -fsSL https://chatgpt.com/codex/install.sh | sh
  else
    echo "Codex already available; leaving it installed."
  fi

  if ! command -v claude >/dev/null 2>&1; then
    curl -fsSL https://claude.ai/install.sh | bash
  else
    echo "Claude Code already available; leaving it installed."
  fi

  if ! command -v copilot >/dev/null 2>&1; then
    brew install --cask copilot-cli
  else
    echo "GitHub Copilot CLI already available; leaving it installed."
  fi
fi

INTEGRATION_FILE="$HOME/.iterm2_shell_integration.zsh"
if [[ ! -s "$INTEGRATION_FILE" ]]; then
  echo "Downloading iTerm2 Zsh Shell Integration..."
  curl -fsSL https://iterm2.com/shell_integration/v2/zsh -o "$INTEGRATION_FILE"
else
  echo "Existing iTerm2 Shell Integration found; leaving it untouched."
fi

ZSHRC="$HOME/.zshrc"
touch "$ZSHRC"
START_MARKER="# >>> macos-developer-terminal-setup >>>"

if ! grep -Fq "$START_MARKER" "$ZSHRC"; then
  BACKUP="${ZSHRC}.backup.$(date +%Y%m%d-%H%M%S)"
  cp "$ZSHRC" "$BACKUP"
  echo "Backed up existing .zshrc to: $BACKUP"

  cat >> "$ZSHRC" <<'ZSH_CONFIG'

# >>> macos-developer-terminal-setup >>>
# Homebrew environment
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# iTerm2 Shell Integration
[[ -r "$HOME/.iterm2_shell_integration.zsh" ]] && source "$HOME/.iterm2_shell_integration.zsh"

# Starship prompt
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Developer aliases
alias ll='ls -lah'
alias gs='git status'
alias lg='git log --oneline --graph --decorate --all'
# <<< macos-developer-terminal-setup <<<
ZSH_CONFIG
else
  echo "Managed .zshrc block already exists; not adding it again."
fi

echo
echo "Core setup completed."
echo "Next:"
echo "  1. Open a new iTerm2 tab or run: source ~/.zshrc"
echo "  2. Import Dracula.itermcolors (see README.md)."
echo "  3. Configure the iTerm2 status bar (see README.md)."
if [[ "$WITH_AI_TOOLS" -eq 1 ]]; then
  echo "  4. Authenticate to each AI CLI interactively."
else
  echo "  4. Install AI CLIs later with: $0 --with-ai-tools"
fi
