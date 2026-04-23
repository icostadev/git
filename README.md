# git-config

Personal git configuration and shell utilities — version-controlled so they're never lost.

## Contents

- `setup-git-aliases.sh` — script to configure all git aliases and global settings via `git config --global`
- `git-functions.zsh` — zsh functions for common git workflows (branch cleanup, worktree management)

## Setup

After cloning, run the setup script to configure git aliases:

```sh
chmod +x ~/workspace/git/setup-git-aliases.sh
~/workspace/git/setup-git-aliases.sh
```

Then add the following to the end of your `~/.zshrc` for the shell functions:

```sh
GIT_FUNCTIONS="$HOME/workspace/git/git-functions.zsh"

if [ -f "$GIT_FUNCTIONS" ]; then
    source "$GIT_FUNCTIONS"
else
    echo "Warning: $GIT_FUNCTIONS not found."
fi
```

Reload your shell:

```sh
source ~/.zshrc
```

## Available commands

### `git-brclean [all]`

Deletes local branches and prunes remote references.

- Default: removes branches already merged into the current branch
- `all`: removes all local branches except `main` and `master`

Always asks for confirmation before deleting.

### `git-wtclean`

Removes all worktrees except the main one, then prunes metadata and remote refs. Returns you to the repo root when done.

### `git-wtadd <branch>`

Creates a new worktree for `<branch>` as a sibling directory named `<repo>-<branch>`, then switches into it.

```sh
git-wtadd my-feature
# creates ../my-repo-my-feature and cd's into it
```
