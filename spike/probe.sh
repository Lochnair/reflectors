#!/usr/bin/env bash
# Records what one runner can measure, as a single JSON object on stdout.
# Usage: probe.sh <runner-label> <fping> <irtt-client>
set -uo pipefail

label=$1 fping=$2 irtt=$3
controls=(9.9.9.9 94.140.14.14 74.82.42.42)
irtt_server=109.224.229.159:2112

case $(cat /sys/class/dmi/id/sys_vendor 2>/dev/null) in
  *Amazon*) cloud=aws ;;
  *Microsoft*) cloud=azure ;;
  *) cloud=unknown ;;
esac

# fping -C prints "host : 1.23 - 4.56" on stderr; "-" is a lost probe.
icmp() {
  sudo "$fping" -C 5 -q -p 500 -t 2000 "$@" "${controls[@]}" 2>&1 | tee /dev/stderr |
    jq -Rn '[inputs | select(test("^[0-9.]+ +:")) | split(" +: +"; "") |
      {key: .[0], value: (.[1] | split(" ") | map(select(test("^[0-9.]+$"))) | length)}] | from_entries'
}

echo=$(icmp)
timestamps=$(icmp --icmp-timestamp)

# The session unravel opens: strict negotiation, no duration limit, 500 ms.
irtt=$(timeout -s INT 15 "$irtt" "$irtt_server" --continuous --interval 500ms --no-stats \
  --format jsonl --events echo_reply,loss --columns event,rtt_us,rd_us,sd_us |
  jq -sc '{replies: map(select(.event == "echo_reply")) | length,
    one_way: map(select(.event == "echo_reply" and .rd_us != null and .sd_us != null)) | length,
    losses: map(select(.event == "loss")) | length}')

ipv6=false
curl -6 -fsS -m 5 -o /dev/null https://one.one.one.one && ipv6=true

jq -nc --arg label "$label" --arg cloud "$cloud" --argjson echo "${echo:-null}" \
  --argjson timestamps "${timestamps:-null}" --argjson irtt "${irtt:-null}" --argjson ipv6 "$ipv6" \
  '{$label, $cloud, $echo, $timestamps, $irtt, $ipv6}'
