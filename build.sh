#!/bin/bash
# A script for preparing binaries of Notwaita Cursors, created by Abdulkaiz Khatri.

set -e

version="${VERSION:-v1.0.0-alpha1}"

error() (
  set -o pipefail
  "$@" 2> >(sed $'s,.*,\e[31m&\e[m,' >&2)
)

with_version() {
  local comment="${1}"
  echo "$comment ($version)"
}

if ! type -p ctgen >/dev/null; then
  error ctgen
  exit 127 # exit program with "command not found" error code
fi

declare -A names
names["Notwaita-Black"]=$(with_version "Black Notwaita")
names["Notwaita-Gray"]=$(with_version "Gray Notwaita")
names["Notwaita-White"]=$(with_version "White Notwaita")

# Cleanup old builds
rm -rf themes bin

# Building Notwaita XCursor binaries
for key in "${!names[@]}"; do
  comment="${names[$key]}"

  ctgen "configs/x.build.toml" -p x11 -d "bitmaps/$key" -n "$key" -c "$comment Xcursors - @niruxx fork" &
  PID=$!
  wait $PID
done

# Building Notwaita Windows binaries
for key in "${!names[@]}"; do
  comment="${names[$key]}"

  ctgen "configs/win_rg.build.toml" -d "bitmaps/$key" -n "$key-Regular" -c "$comment Regular Windows Cursors - @niruxx fork" &
  RG=$!
  ctgen "configs/win_lg.build.toml" -d "bitmaps/$key" -n "$key-Large" -c "$comment Large Windows Cursors - @niruxx fork" &
  LG=$!
  ctgen "configs/win_xl.build.toml" -d "bitmaps/$key" -n "$key-Extra-Large" -c "$comment Extra Large Windows Cursors - @niruxx fork" &
  XL=$!
  wait $RG
  wait $LG
  wait $XL
done

# Compressing Binaries
mkdir -p bin
cd themes || exit

# Every archive needs the license text
for dir in Notwaita-*/; do
  cp ../LICENSE ../COPYING "$dir"
done

for key in "${!names[@]}"; do
  tar -cJvf "../bin/${key}.tar.xz" "${key}" &
  PID=$!
  wait $PID
done

# Compressing Notwaita.tar.xz
cp ../LICENSE ../COPYING .
tar -cJvf "../bin/Notwaita.tar.xz" --exclude="*-Windows" . &
PID=$!
wait $PID

# Compressing Notwaita-*-Windows
for key in "${!names[@]}"; do
  zip -rv "../bin/${key}-Windows.zip" "${key}-Regular-Windows" "${key}-Large-Windows" "${key}-Extra-Large-Windows" &
  PID=$!
  wait $PID
done

cd ..

# Copying License File for 'bitmaps'
cp LICENSE COPYING bitmaps/
zip -rv bin/bitmaps.zip bitmaps
