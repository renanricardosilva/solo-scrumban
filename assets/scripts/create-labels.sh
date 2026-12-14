#!/usr/bin/env bash
# Creates (or updates) the extra labels of the solo-scrumban method in the current repository.
# GitHub's default labels (enhancement, documentation, bug) are kept as they are.
# Usage: from the repository folder, with gh authenticated:  bash create-labels.sh
# Works in bash (Linux, macOS, Git Bash on Windows). In PowerShell, run the "gh label create" lines one at a time.
set -euo pipefail

create() { gh label create "$1" --color "$2" --description "$3" --force; }

create "stretch"  "c5def5" "Sprint stretch goal, outside the commitment"
create "blocked"  "b60205" "Waiting on something external"
create "spike"    "fbca04" "Time-boxed investigation"
create "adr"      "5319e7" "Creates or revises a recorded decision"
create "process"  "0e8a16" "Change to the working method"

echo "Labels ready."
