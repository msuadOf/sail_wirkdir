#!/bin/bash
# sudo apt-get install inotify-tools

# WATCH_DIR="/home/zz/workplace-local/sail_workdir"
WATCH_DIR="."
# 使用 -r 参数启用递归监控
inotifywait -m -r -e close_write --format "%w%f" "$WATCH_DIR" --include '.*\.sh' |
while read filepath
do
    chmod +x "$filepath"
    echo "[auto_x]: chmod +x $filepath"
done