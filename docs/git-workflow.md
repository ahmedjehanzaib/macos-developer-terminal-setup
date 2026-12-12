# Git workflow guide

A compact workflow for everyday feature development.

## Start a feature

```bash
git switch main
git pull
git switch -c feature/meaningful-name
```

Use the default branch name configured by your project (`main`, `master`, or another name).

## Review changes

```bash
gs
git diff
git diff --staged
```

Stage only what you intend to commit. For selective staging, use:

```bash
git add -p
```

## Commit and push

```bash
git add .
git commit -m "Describe the change"
git push -u origin feature/meaningful-name
```

## Inspect history

```bash
lg
git show --stat
```

## Safety reminders

- Review `git status` before switching branches or committing.
- Review diffs before staging and committing.
- Avoid destructive commands such as `git reset --hard` unless you deliberately intend to discard local changes.
- Never commit secrets, credentials, private keys, or `.env` files.
