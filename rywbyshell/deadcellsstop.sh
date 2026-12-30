#!/usr/bin/env bash

APP_ID="deadcells"
INTERVAL=0.2

declare -A paused

cleanup() {
    for pid in "${!paused[@]}"; do
        kill -CONT "$pid" 2>/dev/null || true
    done
}

trap cleanup EXIT
trap 'exit 0' INT TERM HUP

while true; do
    if ! windows=$(niri msg --json windows 2>/dev/null); then
        sleep "$INTERVAL"
        continue
    fi

    while read -r pid focused; do
        [[ "$pid" =~ ^[0-9]+$ ]] || continue

        if [[ "$focused" == "true" ]]; then
            if [[ -n "${paused[$pid]:-}" ]]; then
                kill -CONT "$pid" 2>/dev/null || true
                unset 'paused[$pid]'
            fi
        else
            if [[ -z "${paused[$pid]:-}" ]]; then
                if kill -STOP "$pid" 2>/dev/null; then
                    paused[$pid]=1
                fi
            fi
        fi
    done < <(
        jq -r --arg app "$APP_ID" '
            [.[] | select(.app_id == $app and .pid != null)]
            | group_by(.pid)[]
            | [.[0].pid, any(.[]; .is_focused)]
            | @tsv
        ' <<< "$windows"
    )

    for pid in "${!paused[@]}"; do
        if ! kill -0 "$pid" 2>/dev/null; then
            unset 'paused[$pid]'
        fi
    done

    sleep "$INTERVAL"
done

