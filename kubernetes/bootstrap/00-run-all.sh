#!/bin/bash
set -euo pipefail

for script in ./*.sh; do
    [ -f "$script" ] || continue
    [[ "$(basename "$script")" == "$(basename "$0")" ]] && continue

    echo -e "\n\e[33m--------$script--------\e[0m\n"
    chmod +x "$script"
    "$script"
done
