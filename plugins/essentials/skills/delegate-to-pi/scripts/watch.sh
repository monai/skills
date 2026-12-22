#!/usr/bin/env bash
set -u

id=${1:?SESSION_ID} block=${2:?BLOCK} seen=${3:-0}
start=30
frozen=660
root=${PI_CODING_AGENT_SESSION_DIR:-${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}/sessions}
file=''

finish() { echo "$1 seq=$seen session=${file:-none}"; }
screen() { rex capture -b "$block" --trim | grep -v '^[[:space:]]*$' | tail -n 15 | cut -c1-200; }
entries() { grep '"customType":"delegate"' "$file"; }
idle() { [ -z "$file" ] || tail -n 1 "$file" | grep -qE '"customType":"delegate".*"state":"(DONE|FAILED_[A-Z]+)"'; }

while :; do
  [ -n "$file" ] || file=$(find "$root" -name "*_$id.jsonl" 2>/dev/null | head -n 1)
  if [ -n "$file" ] && count=$(entries | wc -l) && [ "$count" -gt "$seen" ]; then
    seen=$count
    entry=$(entries | tail -n 1)
    finish "$(jq -r .data.state <<<"$entry")"
    jq -r .data.text <<<"$entry"
    exit
  fi

  process=$(rex block call -b "$block" process 2>/dev/null) || { finish GONE; exit; }
  if [ "$(jq .last_exit <<<"$process")" != null ]; then finish EXITED; screen; exit; fi
  if [ "$SECONDS" -ge "$start" ] && idle; then finish NOT_STARTED; screen; exit; fi
  if [ "$SECONDS" -ge "$frozen" ]; then finish FROZEN; screen; exit; fi
  sleep 2
done
