#!/usr/bin/env bash
set -e

# Sets up the current directory as a new repository for worktrees.
# Run it inside the project's directory, without arguments.

if [ -e .git ] || [ -e .bare ]; then
    echo "This directory is already a git repository." >&2
    exit 1
fi

# Keeps all the administrative git files (a.k.a $GIT_DIR) under .bare directory.
#
# Plan is to create worktrees as siblings of this directory.
# Example targeted structure:
# .bare
# main
# new-awesome-feature
# hotfix-bug-12
# ...
git init --bare -b main .bare
echo "gitdir: ./.bare" >.git

# Explicitly sets the remote origin fetch so we can fetch remote branches
git config remote.origin.fetch "+refs/heads/*:refs/remotes/origin/*"
