#!/usr/bin/env bash
set -euo pipefail
read -r -p "Enter folder path to back up: " source_dir

if [[ ! -d "$source_dir" ]]; then
  echo "Error: folder does not exist."
  exit 1
fi

source_dir="$(cd "$source_dir" && pwd)"
folder_name="$(basename "$source_dir")"
timestamp="$(date +%Y%m%d_%H%M%S)"
archive="${folder_name}_backup_${timestamp}.tar.gz"

tar -czf "$archive" -C "$(dirname "$source_dir")" "$folder_name"
echo "Backup created: $archive"
