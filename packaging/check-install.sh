#!/bin/bash
# Checks that the installed themes are complete.
set -e

for theme in Notwaita-Black Notwaita-Gray Notwaita-White; do
  dir="/usr/share/icons/$theme"
  test -f "$dir/index.theme"
  for cursor in left_ptr default pointer text wait grabbing; do
    test "$(head -c 4 "$dir/cursors/$cursor")" = Xcur || { echo "$theme: bad $cursor"; exit 1; }
  done
  broken="$(find "$dir" -xtype l)"
  test -z "$broken" || { echo "Broken links: $broken"; exit 1; }
  test "$(stat -c %U:%a "$dir")" = root:755
done
echo "All themes installed correctly"
