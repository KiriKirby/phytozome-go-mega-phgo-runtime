#!/usr/bin/env sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
build_root="$repo_root/.build"
source_dir="$build_root/muscle"
muscle_commit=29aa0671d0e46c862457749c7f2d87f29007b8eb
generator_commit=806d016

command -v git >/dev/null 2>&1 || { echo "git is required" >&2; exit 2; }
command -v curl >/dev/null 2>&1 || { echo "curl is required" >&2; exit 2; }
command -v g++ >/dev/null 2>&1 || { echo "g++ is required" >&2; exit 2; }
command -v make >/dev/null 2>&1 || { echo "make is required" >&2; exit 2; }
command -v python3 >/dev/null 2>&1 || { echo "Python 3 is required" >&2; exit 2; }

if [ ! -d "$source_dir/.git" ]; then
  mkdir -p "$build_root"
  git clone --filter=blob:none --no-checkout --depth 1 https://github.com/rcedgar/muscle.git "$source_dir"
fi
git -C "$source_dir" fetch --depth 1 origin "$muscle_commit"
git -C "$source_dir" sparse-checkout init --cone
git -C "$source_dir" sparse-checkout set src
git -C "$source_dir" checkout --detach FETCH_HEAD

cd "$source_dir/src"
curl -fsSL "https://raw.githubusercontent.com/rcedgar/vcxproj_make/$generator_commit/vcxproj_make.py" -o vcxproj_make.py
# The upstream generator defaults to -march=native; remove that flag so the
# published Linux amd64 binary runs on older CPUs than this build server.
sed -i 's/ -march=native//g' vcxproj_make.py
chmod +x vcxproj_make.py
./vcxproj_make.py --openmp

mkdir -p "$repo_root/dist/linux-amd64"
cp "$source_dir/bin/muscle" "$repo_root/dist/linux-amd64/muscleUnix64.exe"
chmod +x "$repo_root/dist/linux-amd64/muscleUnix64.exe"
"$repo_root/dist/linux-amd64/muscleUnix64.exe" -version
