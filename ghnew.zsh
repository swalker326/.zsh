# Create a GitHub repo from the current directory.
# Prefills name from package.json "name" if available.
ghnew() {
  emulate -L zsh
  set -e

  # Dependencies check
  command -v gh >/dev/null 2>&1 || { echo "❌ GitHub CLI (gh) not found."; return 1; }
  command -v git >/dev/null 2>&1 || { echo "❌ git not found."; return 1; }

  # Get default name from package.json if possible
  local default=""
  if [[ -f package.json ]]; then
    if command -v jq >/dev/null 2>&1; then
      default=$(jq -r '.name // empty' package.json 2>/dev/null)
    else
      # Fallback without jq
      default=$(sed -n 's/.*"name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' package.json | head -n1)
    fi
  fi

  # Clean up default (drop npm scopes, spaces -> dashes)
  if [[ -n $default ]]; then
    default=${default#@*/}       # remove "@scope/" if present
    default=${default// /-}      # spaces to dashes
  fi

  # Prompt for repo name (prefilled if we have a default)
  local REPO_NAME
  if [[ -n $default ]]; then
    REPO_NAME="$default"
    if [[ -t 0 && -t 1 ]]; then
      vared -p "GitHub repo name: " REPO_NAME
    else
      read -r "REPO_NAME?GitHub repo name [$default]: "
      [[ -z $REPO_NAME ]] && REPO_NAME="$default"
    fi
  else
    read -r "REPO_NAME?GitHub repo name: "
  fi
  [[ -z $REPO_NAME ]] && { echo "❌ Repo name is required."; return 1; }

  # Prompt for visibility (default: private)
  local visibility="private" vis_input
  read -r "vis_input?Visibility [private/public/internal] (default: private): "
  case "$vis_input" in
    public|private|internal) visibility="$vis_input" ;;
  esac

  # Ensure there is a git repo and at least one commit
  if [[ ! -d .git ]]; then
    git init
  fi
  if ! git rev-parse --quiet --verify HEAD >/dev/null; then
    git add .
    git commit -m "Initial commit" 2>/dev/null || true
  fi

  # Avoid clobbering an existing 'origin' remote
  local remote_flag="--remote=origin"
  if git remote get-url origin >/dev/null 2>&1; then
    remote_flag=""
  fi

  # Create the repo on GitHub and push
  gh repo create "$REPO_NAME" --"$visibility" --source=. $remote_flag --push
}
