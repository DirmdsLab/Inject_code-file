#!/bin/bash

timestamp=$(date +%Y%m%d%H%M%S)
session_name="osu-$timestamp"

command_to_run="$HOME/File/Software/Game/Osu/osu.AppImage"

tmux new-session -d -s "$session_name" "$command_to_run; echo 'Press Enter to exit...'; read"

echo "Sesi tmux '$session_name' dibuat dan menjalankan perintah."
echo "Gunakan: tmux attach -t $session_name untuk masuk ke sesi."

tmux attach -t "$session_name"