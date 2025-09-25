#!/usr/bin/env bash
set -euo pipefail

get_uptime_seconds() {
  # Linux: first field is uptime seconds (float)
  awk '{print int($1)}' /proc/uptime
}

format_short() {
  local s=$1 out=""
  local d=$(( s / 86400 )); s=$(( s % 86400 ))  # seconds to days, hours, minutes, seconds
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
  uptime=$(get_uptime_seconds)
  format_short "$uptime"
}

main
