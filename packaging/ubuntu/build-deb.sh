#!/bin/bash
# Usage: build-deb.sh <version> <Notwaita.tar.xz> <output dir>
set -e

version="$1"
tarball="$2"
out="$3"
name="notwaita-cursor-theme"

root="$(mktemp -d)"
trap 'rm -rf "$root"' EXIT
chmod 755 "$root"

install -d "$root/DEBIAN" "$root/usr/share/icons" "$root/usr/share/doc/$name"
tar -xf "$tarball" -C "$root/usr/share/icons"
cat "$root/usr/share/icons/COPYING" "$root/usr/share/icons/LICENSE" >"$root/usr/share/doc/$name/copyright"
rm "$root/usr/share/icons/COPYING" "$root/usr/share/icons/LICENSE"
chmod -R u=rwX,go=rX "$root/usr"

cat >"$root/DEBIAN/control" <<EOF
Package: $name
Version: $version
Architecture: all
Maintainer: niruxx <niruxx@users.noreply.github.com>
Installed-Size: $(du -sk "$root/usr" | cut -f1)
Section: x11
Priority: optional
Homepage: https://github.com/niruxx/notwaita-cursor
Description: Cursor theme inspired by Adwaita
 Notwaita is a cursor theme inspired by the Adwaita icons from the GNOME
 Project. This package installs the Black, Gray and White themes.
EOF

mkdir -p "$out"
dpkg-deb --root-owner-group --build "$root" "$out/${name}_${version}_all.deb"
