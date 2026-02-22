#!/bin/bash

GITHUB_BASE_DIR="${GITHUB_BASE_DIR:-$HOME/projects}"

REPOS=(
  "langchain-anchors"
  "langflow-ollama-podman"
  "langgraph-musl-flow"
  "langraph-node-map"
  "data-structures-concrete"
)

echo "Starting daily GitHub sync..."
echo "Base directory: $GITHUB_BASE_DIR"

for repo in "${REPOS[@]}"; do
  repo_dir="$GITHUB_BASE_DIR/$repo"
  
  if [ -d "$repo_dir/.git" ]; then
    echo "Pulling $repo..."
    cd "$repo_dir" && git pull --rebase
  else
    echo "Skipping $repo (not a git repository)"
  fi
done

echo "Daily sync complete."
