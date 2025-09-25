#!/usr/bin/env bash
set -euo pipefail

get_uptime_seconds() {
  if [[ -r /proc/uptime ]]; then
    # Linux: first field is uptime seconds (float)
    awk '{print int($1)}' /proc/uptime
  elif command -v sysctl >/dev/null 2>&1 && sysctl kern.boottime >/dev/null 2>&1; then
    # macOS: now - boot_time
    local boot_sec now
    boot_sec=$(sysctl -n kern.boottime 2>/dev/null | awk -F'[ ,]+' '/sec/ {print $4; exit}')
    now=$(date +%s)
    echo $(( now - boot_sec ))
  else
    # Fallback: parse `uptime -p` if available
    uptime -p 2>/dev/null | awk '
      BEGIN{ s=0 }
      { for (i=1;i<=NF;i++) {
          if ($(i+1) ~ /^day/)    s += $i*86400
          if ($(i+1) ~ /^hour/)   s += $i*3600
          if ($(i+1) ~ /^minute/) s += $i*60
        }
      }
      END{ print s }'
  fi
}

format_short() {
  local s=$1 out=""
  local d=$(( s / 86400 )); s=$(( s % 86400 ))
  local h=$(( s / 3600  )); s=$(( s % 3600  ))
  local m=$(( s / 60    ))
  local sec=$(( s % 60  ))

  (( d )) && out+="${d}d"
  (( h )) && out+="${h}h"
  (( m )) && out+="${m}m"
  [[ -z $out ]] && out="${sec}s"   # if <1m, show seconds

  printf '%s\n' "$out"
}

main() {
  local secs
  secs=$(get_uptime_seconds)
  format_short "$secs"
}

main
