#!/bin/sh
# Prints 1 when a keyboard other than the internal AT keyboard is present.
found=0
for f in /dev/input/by-path/*-event-kbd; do
    [ -e "$f" ] || continue
    case "$f" in
        *i8042*) ;;
        *) found=1 ;;
    esac
done
if [ "$found" -eq 0 ]; then
    found=$(awk 'BEGIN{RS=""; c=0}
        /Handlers=.*kbd/ && tolower($0) ~ /keyboard/ &&
        $0 !~ /AT Translated Set 2 keyboard/ && $0 !~ /ydotoold/ && $0 !~ /virtual/ {c=1}
        END{print c}' /proc/bus/input/devices)
fi
echo "$found"
