#!/bin/sh
# Prefer the installed executable. Only work around the specific lipo failure.
set -eu
if status=$(biber --version 2>&1); then
    exec biber "$@"
fi
case "$status" in
    *"extracting arm64 binary with lipo failed"*) arch=arm64 ;;
    *"extracting x86_64 binary with lipo failed"*) arch=x86_64 ;;
    *) printf '%s\n' "$status" >&2; exit 1 ;;
esac
# Keep the native copy local to this build and leave MacTeX untouched.
tmp=$(mktemp -d build/biber.XXXXXXXX)
trap 'rm -f "$tmp/biber"; rmdir "$tmp"' EXIT
/usr/bin/lipo "$(command -v biber)" -thin "$arch" -output "$tmp/biber"
"$tmp/biber" "$@"
