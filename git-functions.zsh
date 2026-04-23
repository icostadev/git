git-brclean() {
    local mode=$1
    local branch_list_cmd

    # 1. Determine the mode (default to merged)
    if [[ "$mode" == "all" ]]; then
        echo "Mode: ALL branches (including unmerged)"
        branch_list_cmd="git branch"
    else
        echo "Mode: MERGED branches only (default)"
        branch_list_cmd="git branch --merged"
    fi

    # 2. Identify branches (excluding main, master, and current)
    local branches_to_delete=$(eval $branch_list_cmd | grep -v -E '^\*|main|master')

    if [ -z "$branches_to_delete" ]; then
        echo "No branches found to delete."
        return
    fi

    # 3. List the branches
    echo "The following local branches will be deleted:"
    echo "$branches_to_delete"
    echo ""

    # 4. Confirmation
    echo -n "Are you sure? (y/n): "
    read confirm

    if [[ "$confirm" == [yY]* ]]; then
        # 5. Delete and Prune
        # Use -D for "all" mode to force delete unmerged work
        if [[ "$mode" == "all" ]]; then
            echo "$branches_to_delete" | xargs git branch -D
        else
            echo "$branches_to_delete" | xargs git branch -d
        fi
        
        echo "Pruning remote references..."
        git fetch --prune
        echo "Cleanup complete."
    else
        echo "Cleanup cancelled."
    fi
}

git-wtclean() {
    # 1. Move to root and identify worktrees to delete (excluding the main one)
    # The first line of 'worktree list' is always the main directory
    cd "$(git rev-parse --show-toplevel)" || return
    local targets=$(git worktree list --porcelain | grep "^worktree" | cut -d " " -f 2 | tail -n +2)

    if [ -z "$targets" ]; then
        echo "No extra worktrees found to clean."
        return
    fi

    # 2. List the worktrees that will be deleted
    echo "The following worktrees will be removed:"
    echo "$targets"
    echo ""

    # 3. Ask for confirmation (Zsh-safe)
    echo -n "Are you sure you want to force-remove these worktrees? (y/n): "
    read confirm

    if [[ "$confirm" == [yY]* ]]; then
        # 4. Remove the worktrees
        echo "$targets" | xargs -n 1 git worktree remove --force
        
        # 5. Prune and cleanup
        echo "Pruning worktree metadata and remote references..."
        git worktree prune
        git fetch --prune
        echo "Cleanup complete."
    else
        echo "Cleanup cancelled."
    fi
}

git-wtadd() {
    local branch=$1
    
    # 1. Validation: Ensure a branch name was provided
    if [ -z "$branch" ]; then
        echo "Error: Please provide a branch name."
        echo "Usage: git-wtadd <branch-name>"
        return 1
    fi

    # 2. Setup paths
    local repo_root=$(git rev-parse --show-toplevel 2>/dev/null)
    if [ -z "$repo_root" ]; then
        echo "Error: Not a git repository."
        return 1
    fi

    local repo_name=$(basename "$repo_root")
    local target="../${repo_name}-${branch}"

    # 3. Check if target directory already exists to prevent conflicts
    if [ -d "$target" ]; then
        echo "Error: Directory '$target' already exists."
        return 1
    fi

    # 4. Action: Add worktree and create branch
    echo "Creating worktree at: $target"
    if git worktree add "$target" -b "$branch"; then
        cd "$target"
        echo "Now in worktree: $(pwd)"
    else
        echo "Failed to create worktree."
        return 1
    fi
}