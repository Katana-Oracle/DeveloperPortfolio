#!/usr/bin/env bash
# Author: Krishnendu Manna
# Purpose: Create and log a compressed backup of a folder.

set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <source-folder>" >&2
    exit 1
fi

if [[ ! -d "$1" ]]; then
    echo "Error: folder not found: $1" >&2
    exit 1
fi

source_dir=$(cd -- "$1" && pwd -P)
source_parent=$(dirname -- "$source_dir")
source_name=$(basename -- "$source_dir")

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive="$backup_dir/backup_${timestamp}.tar.gz"
log_file="$backup_dir/backup.log"

if tar -czf "$archive" -C "$source_parent" "$source_name"; then
    archive_size=$(du -h "$archive" | awk '{print $1}')
    message="SUCCESS | archive=$archive | size=$archive_size"
    printf '%s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$message" | tee -a "$log_file"
else
    result=$?
    message="FAILED | source=$source_dir | exit_code=$result"
    printf '%s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$message" | tee -a "$log_file"
    exit "$result"
fi
