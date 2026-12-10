#!/usr/bin/env sh
set -eu

platform=${1:-linux-amd64}
repo_root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
dist_dir="$repo_root/dist/$platform"
package_dir=$(mktemp -d)
trap 'rm -rf "$package_dir"' EXIT HUP INT TERM

case "$platform" in
  linux-amd64)
    runtime_name=mega-phgo-runtime
    muscle_name=muscleUnix64.exe
    archive_name=mega-phgo-runtime_linux_amd64.tar.gz
    ;;
  *) echo "Unsupported package target: $platform" >&2; exit 2 ;;
esac

runtime="$dist_dir/$runtime_name"
muscle="$dist_dir/$muscle_name"
test -x "$runtime" || { echo "Missing runtime executable: $runtime" >&2; exit 1; }
test -x "$muscle" || { echo "Missing runtime-owned MUSCLE executable: $muscle" >&2; exit 1; }
"$runtime" --phgo-runtime-probe
"$muscle" -version

cp "$runtime" "$package_dir/$runtime_name"
cp "$muscle" "$package_dir/$muscle_name"
tar -C "$package_dir" -czf "$repo_root/dist/$archive_name" "$runtime_name" "$muscle_name"
(cd "$repo_root/dist" && sha256sum "$archive_name" > SHA256SUMS.txt)
printf 'Created %s\n' "$repo_root/dist/$archive_name"
