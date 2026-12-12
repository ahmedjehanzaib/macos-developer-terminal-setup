# Troubleshooting

## Starship reports a TOML parse error

Inspect the configuration:

```bash
cat ~/.config/starship.toml
```

A Starship config file must contain TOML settings. Do not paste terminal output, shell commands, or prompt text into it. If you are unsure, temporarily move the file aside and open a new shell:

```bash
mv ~/.config/starship.toml ~/.config/starship.toml.bak
```

## Prompt glyphs are missing or misaligned

- Confirm the active iTerm2 profile uses a compatible Nerd Font.
- Check **Settings → Profiles → Text**.
- Restart the tab after changing fonts.

## Shell Integration does not appear active

```bash
ls -l ~/.iterm2_shell_integration.zsh
grep -n 'iterm2_shell_integration' ~/.zshrc
```

Open a new tab after installation. The `ITERM_SESSION_ID` environment variable alone does not prove that Shell Integration is loaded.

## Alias is not found

```bash
grep -n 'macos-developer-terminal-setup' ~/.zshrc
source ~/.zshrc
type gs
```

## Homebrew command is not found

Check the standard Apple Silicon and Intel Homebrew paths:

```bash
ls -l /opt/homebrew/bin/brew
ls -l /usr/local/bin/brew
```

Then initialize the matching Homebrew environment as described in the README.

## AI CLI is installed but not authenticated

Launch the relevant CLI and follow its current sign-in flow. Do not store tokens or credentials in this repository.
