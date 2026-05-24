#!/bin/bash
# install.sh — sync terminal skills from this repo to Claude Code's skills directory.
# Desktop skills (skills-desktop/) are NOT synced — those are managed manually
# by pasting into Claude.ai Projects.
#
# Usage:
#   ./install.sh              Install all terminal skills
#   ./install.sh <skill-name> Install only the named terminal skill

set -e

# CHANGE THIS if your Claude Code reads skills from a different location
ACTIVE_DIR="$HOME/.claude/skills"

# Make sure the target directory exists
mkdir -p "$ACTIVE_DIR"

# Get the directory this script lives in
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_DIR/skills-terminal"

if [ ! -d "$SKILLS_DIR" ]; then
    echo "Error: $SKILLS_DIR not found. Are you running from the repo root?"
    exit 1
fi

# If a skill name was passed, install just that one
if [ -n "$1" ]; then
    if [ -d "$SKILLS_DIR/$1" ]; then
        cp -r "$SKILLS_DIR/$1" "$ACTIVE_DIR/"
        echo "Installed: $1"
    else
        echo "Error: skill '$1' not found in $SKILLS_DIR"
        echo "Available terminal skills:"
        ls "$SKILLS_DIR" 2>/dev/null || echo "  (none yet)"
        exit 1
    fi
    exit 0
fi

# Otherwise, install all terminal skills
echo "Installing all terminal skills to $ACTIVE_DIR"

# Check if there are any skills to install
if [ -z "$(ls -A "$SKILLS_DIR" 2>/dev/null)" ]; then
    echo "  (no terminal skills found yet)"
    exit 0
fi

for skill_path in "$SKILLS_DIR"/*/; do
    skill_name=$(basename "$skill_path")
    cp -r "$skill_path" "$ACTIVE_DIR/"
    echo "  ✓ $skill_name"
done

echo "Done."
echo ""
echo "Note: desktop skills (skills-desktop/) are not synced — paste those"
echo "into your Claude.ai Projects manually."
