#!/bin/sh
set -eu

APP_ROOT="/usr/share/flutter/timer_app"

bundle_dir=""
for mode in release jit_release profile debug; do
    candidate="$(find "$APP_ROOT" -mindepth 2 -maxdepth 2 -type d -name "$mode" 2>/dev/null | head -n 1 || true)"
    if [ -n "$candidate" ] && [ -d "$candidate/data/flutter_assets" ] && [ -f "$candidate/lib/libapp.so" ]; then
        bundle_dir="$candidate"
        break
    fi
done

if [ -z "$bundle_dir" ]; then
    echo "timer-app-launch: no Flutter bundle found under $APP_ROOT" >&2
    exit 1
fi

if command -v flutter-auto >/dev/null 2>&1; then
    flutter-auto --bundle="$bundle_dir" --fullscreen && exit 0 || true
    flutter-auto --bundle="$bundle_dir" -f && exit 0 || true
    flutter-auto --fullscreen "$bundle_dir" && exit 0 || true
    flutter-auto -f "$bundle_dir" && exit 0 || true
    cd "$bundle_dir"
    exec flutter-auto --fullscreen
fi

if command -v flutter-client >/dev/null 2>&1; then
    flutter-client --bundle="$bundle_dir" --fullscreen && exit 0 || true
    flutter-client --fullscreen "$bundle_dir" && exit 0 || true
    flutter-client --bundle="$bundle_dir" && exit 0 || true
    flutter-client "$bundle_dir" && exit 0 || true
    cd "$bundle_dir"
    exec flutter-client --fullscreen
fi

echo "timer-app-launch: neither flutter-auto nor flutter-client is installed" >&2
exit 1
