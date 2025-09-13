gwth() {
  echo "Git Worktree ZSH Commands:"
  echo "-------------------------"
  echo "gwtl       - List all worktrees"
  echo "gwtadd     - Add a worktree (usage: gwtadd ../path branch-name)"
  echo "gwtrm      - Remove a worktree (usage: gwtrm path-to-worktree)"
  echo "gwtmv      - Move a worktree (usage: gwtmv path-to-worktree new-path)"
  echo "gwtp       - Prune worktree information"
  echo "gwtnew     - Create a new branch and worktree (usage: gwtnew branch-name [start-point])"
  echo "gwth       - Display this help message"
}
# Git worktree aliases
alias gwtpr='git worktree prune'
alias gwtl='git worktree list'  # List all worktrees
alias gwtadd='git worktree add'  # Add a worktree (use: gwtadd ../path branch-name)
alias gwtrm='git worktree remove'  # Remove a worktree (use: gwtrm path-to-worktree)
alias gwtmv='git worktree move'  # Move a worktree (use: gwtmv path-to-worktree new-path)
alias gwtp='git worktree prune'  # Prune worktree information

# More advanced worktree function
  gwtnew() {
    if [ "$#" -lt 2 ]; then
      echo "Usage: gwtnew BRANCH_NAME PATH [START_POINT]"
      return 1
    fi

    # Get the directory path and basename
    dir_path=$(dirname "$2")
    base_name=$(basename "$2")

    # Add "WT-" prefix to the directory name
    new_path="${dir_path}/WT-${base_name}"

    git worktree add -b "$1" "$new_path" "${3:-HEAD}"
  }