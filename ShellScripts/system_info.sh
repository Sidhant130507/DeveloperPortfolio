#!/usr/bin/env bash
set -euo pipefail
echo "===== SYSTEM INFORMATION ====="
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "Date: $(date)"
echo "Current directory: $(pwd)"
echo "Kernel: $(uname -r)"
