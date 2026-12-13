#!/bin/bash
# Mirror sync script for Paginas Amarillas de Grupo Dia
# This script synchronizes between GitHub and GitLab

set -e

GITHUB_REPO="git@github.com:BENDER35/paginas-amarillas-grupo-dia.git"
GITLAB_REPO="https://gitlab.com/BENDER35/paginas-amarillas-grupo-dia.git"

# Function to push to GitHub
push_github() {
    echo "Pushing to GitHub..."
    git push origin master 2>/dev/null || echo "GitHub push failed or no origin"
}

# Function to push to GitLab
push_gitlab() {
    echo "Pushing to GitLab..."
    # The GitLab remote needs to be set up by the user
    # git push gitlab master 2>/dev/null || echo "GitLab push failed - create project first"
}

# Main mirror logic
case "$1" in
    github)
        push_github
        ;;
    gitlab)
        push_gitlab
        ;;
    bidirectional)
        echo "Running bidirectional mirror sync..."
        push_github
        # push_gitlab  # Uncomment after creating GitLab project
        echo "Bidirectional sync complete (GitLab mirror needs project setup)"
        ;;
    *)
        echo "Usage: $0 {github|gitlab|bidirectional}"
        exit 1
        ;;
esac
