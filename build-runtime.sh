#!/usr/bin/env sh
set -eu

platform=${1:-linux-amd64}
case "$platform" in
  linux-amd64) expected_os=linux; expected_cpu=x86_64 ;;
  *) echo "Unsupported host build target: $platform" >&2; exit 2 ;;
esac

actual_os=$(uname -s | tr '[:upper:]' '[:lower:]')
actual_cpu=$(uname -m)
if [ "$actual_os" != "$expected_os" ] || [ "$actual_cpu" != "$expected_cpu" ]; then
  echo "Build $platform on a matching host; found $actual_os/$actual_cpu" >&2
  exit 2
fi

command -v lazbuild >/dev/null 2>&1 || { echo "lazbuild is required" >&2; exit 2; }
project="MEGA12.1-source/PHgoRuntime/mega-phgo-runtime.lpi"
output_dir="dist/$platform"
mkdir -p "$output_dir"
lazbuild "$project" --build-mode=Release --widgetset=nogui

binary="MEGA12.1-source/PHgoRuntime/lib/x86_64-linux/mega-phgo-runtime"
if [ ! -x "$binary" ]; then
  echo "Expected executable was not produced: $binary" >&2
  exit 1
fi
cp "$binary" "$output_dir/mega-phgo-runtime"
"$output_dir/mega-phgo-runtime" --phgo-runtime-probe
