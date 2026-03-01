#!/bin/bash

INPUT=$(cat)

NOTIFICATION_TYPE=$(echo "$INPUT" | python3 -c "
import sys, json
try:
    d = json.load(sys.stdin)
    print(d.get('notification_type', d.get('hook_event_name', 'unknown')))
except:
    print('unknown')
" 2>/dev/null)

case "$NOTIFICATION_TYPE" in
  "stop"|"Stop")
    SOUND="Glass"
    MESSAGE="タスクが完了しました"
    ;;
  *)
    SOUND="Ping"
    MESSAGE="許可または入力が必要です"
    ;;
esac

/usr/bin/afplay "/System/Library/Sounds/${SOUND}.aiff"
osascript -e "display notification \"${MESSAGE}\" with title \"Claude Code\""
