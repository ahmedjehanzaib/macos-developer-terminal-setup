# macOS Developer Terminal Cheatsheet

A practical reference for everyday terminal work after completing the setup.

## 1. Navigation

| Command | What it does |
|---|---|
| `pwd` | Print the current directory |
| `ls` | List visible files |
| `ls -lah` or `ll` | List all files with details and readable sizes |
| `cd path/to/project` | Move into a directory |
| `cd ..` | Move up one directory |
| `cd -` | Return to the previous directory |
| `mkdir -p path/to/folder` | Create nested directories |
| `open .` | Open the current directory in Finder |
| `clear` | Clear the visible terminal screen |

**Tip:** Use Tab completion instead of typing full paths. Type part of a filename or directory and press `Tab`.

## 2. Search and inspect

| Command | What it does |
|---|---|
| `grep -R "text" .` | Search text recursively (can be noisy) |
| `find . -name "*.ts"` | Find TypeScript files |
| `git grep "TODO"` | Search tracked files in a Git repository |
| `du -sh *` | Show sizes of items in the current directory |
| `df -h` | Show available disk space |
| `which node` | Show the executable path |
| `command -v codex` | Check whether a command is available |

If installed, `rg "pattern"` (ripgrep) is a fast code-search alternative.

## 3. Your configured aliases

| Alias | Expands to | Use |
|---|---|---|
| `ll` | `ls -lah` | Detailed file listing |
| `gs` | `git status` | Check working-tree status |
| `lg` | `git log --oneline --graph --decorate --all` | Visualize commit history |

Aliases are shortcuts, not separate programs. Inspect them with `alias ll`, `alias gs`, or `alias lg`.

## 4. Git workflow

### Start work on a feature

```bash
git switch main
git pull
git switch -c feature/short-description
```

### Review and commit changes

```bash
gs
git diff
git diff --staged
git add .
git commit -m "Describe the change"
lg
```

### Push a branch

```bash
git push -u origin feature/short-description
```

### Useful Git commands

| Command | What it does |
|---|---|
| `git status` / `gs` | Show changed files and branch |
| `git diff` | Show unstaged changes |
| `git diff --staged` | Show staged changes |
| `git add -p` | Stage selected hunks interactively |
| `git switch branch-name` | Switch branches |
| `git switch -c branch-name` | Create and switch to a branch |
| `git fetch --all --prune` | Fetch and remove stale remote-tracking refs |
| `git log --oneline --graph --decorate --all` / `lg` | View commit graph |
| `git stash push -m "message"` | Temporarily save uncommitted changes |
| `git stash list` | List saved stashes |

Review `git diff` and `gs` before committing. Avoid `git reset --hard` unless you understand that it discards uncommitted changes.

## 5. iTerm2 productivity

| Shortcut | Action |
|---|---|
| `⌘ + T` | New tab |
| `⌘ + W` | Close tab |
| `⌘ + D` | Split pane vertically |
| `⌘ + Shift + D` | Split pane horizontally |
| `⌘ + [` / `⌘ + ]` | Move between panes (default bindings may vary) |
| `⌘ + F` | Find text in terminal scrollback |
| `⌘ + K` | Clear scrollback |
| `⌘ + Shift + [` / `⌘ + Shift + ]` | Previous / next tab |

If a shortcut behaves differently, inspect **iTerm2 → Settings → Keys → Key Bindings**; custom bindings and macOS keyboard settings can override defaults.

### Hotkey Window

If configured, use your chosen global Hotkey Window shortcut to show or hide a terminal from another application. The exact shortcut is the one assigned in your iTerm2 profile.

## 6. Monitor your Mac

| Command | What it does |
|---|---|
| `btop` | Interactive CPU, memory, process, and system monitor |
| `top` | Live process list |
| `ps aux` | Snapshot of running processes |
| `df -h` | Disk capacity and free space |
| `du -sh folder` | Size of a folder |

Quit `btop` or `top` with `q`.

## 7. Node.js and project commands

Examples vary by project and package manager:

```bash
node --version
npm --version
npm install
npm run dev
npm test
```

For a project using pnpm or yarn, use the package manager and scripts defined by that repository. Check `package.json` before assuming a script exists.

## 8. AI coding CLIs

Run these from the root of the project you want the agent to work on:

```bash
codex
claude
copilot
```

Good habits:

1. Start in the correct project directory.
2. Ask the agent to inspect the project before requesting broad changes.
3. State constraints clearly (for example, “do not modify files”).
4. Review diffs and run tests before accepting changes.
5. Do not paste secrets, private keys, passwords, or customer data into prompts.
6. Understand the permissions and approval prompts of each tool.

Example read-only first prompt:

> Inspect this repository. Summarize its architecture, main technologies, important scripts, and how to run tests. Do not modify any files.

## 9. Optional fuzzy search and history

If you chose to install `fzf` and Atuin:

- `fzf` provides interactive fuzzy selection.
- Atuin can provide searchable shell history; its keybinding is commonly `Ctrl + R` after its shell integration is configured.

These features are optional and are not enabled by the base setup script. See each project's official setup guide.

## 10. A simple start-of-day routine

```bash
cd ~/path/to/your/project
gs
git pull
npm run dev
```

Open another iTerm2 tab for tests, logs, or an AI coding assistant. Use split panes when you need two terminal views at once.

## 11. Help and discovery

```bash
command --help
man command
type alias_name
which executable
```

Replace `command`, `alias_name`, or `executable` with the item you want to inspect. Press `q` to exit most manual pages and terminal pagers.
