# macOS Developer Terminal Setup

A practical, repeatable terminal environment for software development on macOS.

This repository helps developers set up **iTerm2, Zsh, Starship, Dracula colors, shell integration, useful CLI utilities, and optional AI coding CLIs** on a new Mac. It also includes a daily-use cheatsheet and workflow guides.

> **Scope:** macOS only. Zellij is intentionally excluded.

## Why this setup?

A developer spends a lot of time in the terminal: navigating projects, running applications, inspecting logs, working with Git, managing processes, and using AI coding assistants. This setup aims to make those tasks more consistent, discoverable, and comfortable.

### What each component does

| Component | What it is | Why include it |
|---|---|---|
| iTerm2 | macOS terminal emulator | Profiles, tabs, split panes, search, hotkeys, and a configurable status bar |
| Zsh | Interactive shell | A capable shell included with modern macOS installations |
| Homebrew | macOS package manager | A consistent way to install and update developer tools |
| Starship | Cross-shell prompt | Shows useful context such as the current directory, Git branch, and language versions |
| Dracula | Terminal color scheme | A high-contrast dark palette with vivid colors |
| iTerm2 Shell Integration | iTerm2/Zsh integration | Adds command marks, shell awareness, and directory/history features |
| Shell aliases | Short command names | Reduce repetitive typing for common tasks |
| btop | Interactive system monitor | Inspect CPU, memory, processes, and system load |
| Codex CLI | AI coding agent | Work with a coding agent from a project directory |
| Claude Code | AI coding agent | Explore, modify, and reason about code from the terminal |
| GitHub Copilot CLI | AI terminal assistant | Get help with shell and development tasks from the command line |

### Recommended versus optional

**Core environment:** iTerm2, Zsh, Homebrew, Starship, Dracula, Shell Integration, and the aliases.

**Useful utility:** `btop`.

**Optional AI tools:** Codex CLI, Claude Code, and GitHub Copilot CLI. Install only the tools you use. Each requires its own account/subscription or supported authentication method.

The setup script installs the core environment and `btop`. AI CLIs are opt-in with `--with-ai-tools` so a new machine does not install them unexpectedly.

## Quick start

1. Install or open iTerm2.
2. Clone this repository:

   ```bash
   git clone https://github.com/<YOUR-GITHUB-USERNAME>/macos-developer-terminal-setup.git
   cd macos-developer-terminal-setup
   ```

3. Review the script, then run:

   ```bash
   chmod +x scripts/setup-macos.sh
   ./scripts/setup-macos.sh
   ```

4. To include AI coding CLIs:

   ```bash
   ./scripts/setup-macos.sh --with-ai-tools
   ```

5. Open a new iTerm2 tab, or reload your shell:

   ```bash
   source ~/.zshrc
   ```

6. Complete the manual iTerm2 appearance and status-bar steps below.

## What the setup script does

- Checks that it is running on macOS.
- Installs Homebrew if it is missing.
- Installs iTerm2, Starship, and btop with Homebrew.
- Optionally installs Codex CLI, Claude Code, and GitHub Copilot CLI.
- Downloads the official iTerm2 Zsh Shell Integration script if it is not already present.
- Creates a timestamped backup of `~/.zshrc` before editing it.
- Adds one clearly marked configuration block, without replacing the rest of your `.zshrc`.
- Adds these aliases:
  - `ll` — detailed directory listing (`ls -lah`)
  - `gs` — Git status
  - `lg` — compact decorated Git commit graph

The script is designed to be safe to re-run. It does not configure GUI-only iTerm2 profile settings, sign in to AI tools, or install optional tools such as `fzf` and Atuin.

## Manual iTerm2 configuration

Some settings are profile-specific and should be selected in the iTerm2 interface rather than silently overwritten by a script.

### 1. Dracula color scheme

1. Download the iTerm2 scheme from [Dracula for iTerm](https://github.com/dracula/iterm).
2. In iTerm2, open **Settings → Profiles → Colors**.
3. Select **Color Presets… → Import…** and choose `Dracula.itermcolors`.
4. Select **Dracula** from **Color Presets…**.

### 2. Font

Install a Nerd Font if you want extra prompt glyphs. MesloLGS Nerd Font is a common Starship-friendly choice. Then select it under **Settings → Profiles → Text**.

If symbols appear as boxes or question marks, check the selected font before changing Starship.

### 3. Shell Integration

The setup script installs and sources iTerm2's Zsh integration. Open a new tab after setup.

You can verify the file and startup line:

```bash
ls -l ~/.iterm2_shell_integration.zsh
grep -n 'iterm2_shell_integration' ~/.zshrc
```

Official guide: [iTerm2 Shell Integration](https://iterm2.com/documentation-shell-integration.html).

### 4. Status bar

1. Open **iTerm2 → Settings → Profiles → Session**.
2. Enable **Status bar enabled**.
3. Select **Configure Status Bar**.
4. Choose a compact set of components, for example:
   - Current Directory
   - Git State (if available in your iTerm2 version)
   - CPU Utilization
   - Memory Utilization
   - Clock

Avoid adding so many indicators that the terminal becomes crowded.

### 5. Starship

The setup script initializes Starship from `~/.zshrc`. Its default prompt is usable immediately.

To customize it, create `~/.config/starship.toml`. See the [Starship configuration guide](https://starship.rs/config/).

## Daily-use cheatsheet

See **[CHEATSHEET.md](CHEATSHEET.md)** for navigation, search, Git, process monitoring, iTerm2 shortcuts, and AI CLI workflows.

## Optional productivity tools

These are not installed by the default script. Add them only if they fit your workflow:

- [fzf](https://github.com/junegunn/fzf) — fuzzy finder for files, command history, and other lists.
- [Atuin](https://atuin.sh/) — searchable shell history with optional sync.
- [ripgrep](https://github.com/BurntSushi/ripgrep) — fast text search (`rg`).
- [fd](https://github.com/sharkdp/fd) — user-friendly alternative to `find`.
- [jq](https://jqlang.org/) — inspect and transform JSON from the command line.

Install selected tools with Homebrew, for example:

```bash
brew install fzf atuin ripgrep fd jq
```

Follow each tool's official setup instructions before assuming its shell integration is active.

## AI CLI authentication

The setup script installs AI CLIs only when `--with-ai-tools` is supplied. Authentication is always a separate, interactive step:

```bash
codex
claude
copilot
```

Follow each tool's own sign-in prompts. Do not put API keys, access tokens, or credentials in this repository.

## Verify the environment

```bash
brew --version
starship --version
btop --version
codex --version     # if installed
claude --version    # if installed
copilot --version   # if installed
```

Check the aliases:

```bash
type ll
type gs
type lg
```

## Updating

```bash
brew update
brew upgrade
```

Check each AI CLI's official documentation for its current update process.

## Troubleshooting

- **Starship configuration parse error:** inspect `~/.config/starship.toml`. It must contain valid TOML, not terminal output or shell commands.
- **Prompt symbols look wrong:** select a compatible Nerd Font in the active iTerm2 profile.
- **Shell Integration not active:** open a new tab and check the integration file and `.zshrc` source line.
- **Alias not found:** run `source ~/.zshrc` or open a new tab; check that the managed block exists.
- **A CLI command is missing:** verify the installation completed and that Homebrew's shell environment is loaded.

More detail: [docs/troubleshooting.md](docs/troubleshooting.md).

## License

MIT. See [LICENSE](LICENSE).
