# Tool overview: what and why

This guide explains the role of each component in the macOS Developer Terminal Setup.

## iTerm2

**Role:** Terminal emulator.

iTerm2 is the application window in which the shell runs. Its profiles, tabs, split panes, search, hotkey window, and status bar make it easier to organize long development sessions.

## Zsh

**Role:** Shell.

Zsh interprets commands and runs shell scripts. It is included with modern macOS versions and provides features such as completion, history, and customization.

## Homebrew

**Role:** Package manager.

Homebrew installs and updates command-line tools and macOS applications. It makes a machine setup repeatable and reduces manual downloads.

## Starship

**Role:** Shell prompt.

Starship displays contextual information in the prompt, such as the current directory, Git branch, and detected language/runtime versions. It is customizable through `~/.config/starship.toml`.

## Dracula

**Role:** Color scheme.

Dracula is a dark palette with vivid accent colors. In this setup it is imported as an iTerm2 color preset; it does not change the shell or command behavior.

## iTerm2 Shell Integration

**Role:** Connects the interactive shell with iTerm2 features.

It provides shell-aware features such as command marks, directory tracking, and command history integration. It is separate from Starship.

## Aliases

**Role:** Shortcuts for frequent commands.

This repository defines `ll`, `gs`, and `lg`. Aliases save keystrokes, but remain ordinary shell aliases that can be inspected with `type` or `alias`.

## btop

**Role:** Interactive system monitor.

Use btop to inspect processes and system resource usage when a build, test suite, or development server is consuming unusual CPU or memory.

## AI coding CLIs

**Role:** AI assistance from a project directory.

Codex CLI, Claude Code, and GitHub Copilot CLI let developers interact with AI tools from the terminal. They are optional, have different product capabilities and account requirements, and should be authenticated using their official interactive flows.
