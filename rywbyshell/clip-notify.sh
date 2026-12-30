#!/usr/bin/env bash

wl-paste -t text --watch bash -c '
    [[ -f "${XDG_RUNTIME_DIR:-$HOME}/.tuicl-paused" ]] && exit 0
    raw_text=$(head -c 200 | iconv -f UTF-8 -t UTF-8 -c | tr "\n" " ")
    text="${raw_text:0:150}"
    if [ ${#raw_text} -gt 150 ]; then
        text="$text..."
    fi
    if [ -n "$text" ]; then
        notify-send "Copied" "$text" -t 2000 -h string:x-canonical-private-synchronous:clipboard
    fi
'
