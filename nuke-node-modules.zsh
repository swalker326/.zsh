# Delete all node_modules directories recursively
nnm() {
  echo "Searching for node_modules directories..."
  local dirs=$(find . -name "node_modules" -type d 2>/dev/null)
  
  if [[ -z "$dirs" ]]; then
    echo "No node_modules directories found."
    return 0
  fi
  
  echo "$dirs"
  echo ""
  echo -n "Delete all these node_modules directories? (y/N): "
  read -r confirm
  
  if [[ $confirm =~ ^[Yy]$ ]]; then
    echo "Deleting node_modules directories..."
    find . -name "node_modules" -type d -exec rm -rf {} + 2>/dev/null
    echo "Done! All node_modules directories have been deleted."
  else
    echo "Operation cancelled."
  fi
}