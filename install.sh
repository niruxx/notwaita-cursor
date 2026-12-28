#!/usr/bin/env bash
# Installs or uninstalls the Notwaita cursor themes on Linux.
# Run it without arguments for a menu, or see --help.

set -euo pipefail

REPO="https://github.com/niruxx/notwaita-cursor"
PACKAGE="notwaita-cursor-theme"
SYSTEM_DIR="/usr/share/icons"

action=""
scope=""
color=""
version="latest"
archive=""
tmp=""

usage() {
  cat <<EOF
Install or uninstall the Notwaita cursor themes.

Usage: install.sh [install|uninstall] [options]

  --user            Only for you, in ~/.icons (default)
  --system          For every user, in $SYSTEM_DIR (asks for sudo)
  --theme COLOR     black, gray, white or all (default: all)
  --version TAG     Install a specific release instead of the latest
  --file ARCHIVE    Install from a downloaded Notwaita.tar.xz
  -h, --help        Show this help

Without arguments, it asks what to do.
EOF
}

die() {
  echo "Error: $*" >&2
  exit 1
}

need_value() {
  [ -n "${2:-}" ] || die "$1 needs a value"
}

has_terminal() {
  { : </dev/tty; } 2>/dev/null
}

# ask <question> <option>... : prints the number of the chosen option
ask() {
  local question="$1" reply i=1 option
  shift
  {
    echo
    echo "$question"
    for option in "$@"; do
      echo "  $i) $option"
      i=$((i + 1))
    done
  } >/dev/tty
  while true; do
    printf 'Choose [1]: ' >/dev/tty
    read -r reply </dev/tty || exit 1
    reply="${reply:-1}"
    if [[ $reply =~ ^[1-9]$ ]] && [ "$reply" -le "$#" ]; then
      echo "$reply"
      return
    fi
  done
}

as_root() {
  if [ "$(id -u)" -eq 0 ]; then
    "$@"
  elif command -v sudo >/dev/null; then
    sudo "$@"
  elif command -v doas >/dev/null; then
    doas "$@"
  else
    die "--system needs root. Install sudo or run this as root."
  fi
}

# Runs a command with the rights the chosen scope needs
run() {
  if [ "$scope" = system ]; then
    as_root "$@"
  else
    "$@"
  fi
}

download() {
  if command -v curl >/dev/null; then
    curl -fsSL --retry 2 -o "$2" "$1"
  elif command -v wget >/dev/null; then
    wget -qO "$2" "$1"
  else
    die "curl or wget is needed to download the themes"
  fi
}

# Files that belong to a distro package must be changed by its package manager
check_not_packaged() {
  local path="$1" remove=""
  [ "$scope" = system ] && [ -e "$path" ] || return 0
  if command -v pacman >/dev/null && pacman -Qqo "$path" >/dev/null 2>&1; then
    remove="sudo pacman -R $PACKAGE"
  elif command -v rpm >/dev/null && rpm -qf "$path" >/dev/null 2>&1; then
    remove="sudo dnf remove $PACKAGE"
  elif command -v dpkg >/dev/null && dpkg -S "$path" >/dev/null 2>&1; then
    remove="sudo apt remove $PACKAGE"
  fi
  [ -z "$remove" ] || die "$path was installed by your package manager. Remove it with: $remove"
}

fetch_archive() {
  local url="$REPO/releases/latest/download" expected
  [ "$version" = latest ] || url="$REPO/releases/download/$version"

  archive="$tmp/Notwaita.tar.xz"
  echo "Downloading Notwaita ($version)..."
  download "$url/Notwaita.tar.xz" "$archive" || die "could not download $url/Notwaita.tar.xz"
  download "$url/SHA256SUMS" "$tmp/SHA256SUMS" || die "could not download the checksums"

  expected="$(awk '$2 == "Notwaita.tar.xz" { print $1 }' "$tmp/SHA256SUMS")"
  [ -n "$expected" ] || die "this release has no checksum for Notwaita.tar.xz"
  [ "$(sha256sum "$archive" | cut -d' ' -f1)" = "$expected" ] ||
    die "the download is damaged (checksum mismatch), nothing was installed"
}

install_themes() {
  local theme
  for theme in "${themes[@]}"; do
    check_not_packaged "$dir/$theme"
  done

  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  if [ -n "$archive" ]; then
    [ -f "$archive" ] || die "$archive does not exist"
  else
    fetch_archive
  fi

  mkdir "$tmp/themes"
  tar -xf "$archive" -C "$tmp/themes" || die "could not unpack $archive"
  for theme in "${themes[@]}"; do
    [ -f "$tmp/themes/$theme/index.theme" ] || die "$theme is not in $archive"
  done
  chmod -R u=rwX,go=rX "$tmp/themes"

  run mkdir -p "$dir"
  for theme in "${themes[@]}"; do
    # Copy next to the old theme first, so a failed copy leaves it untouched
    run rm -rf "$dir/.$theme.new"
    run cp -RP "$tmp/themes/$theme" "$dir/.$theme.new"
    run rm -rf "${dir:?}/$theme"
    run mv "$dir/.$theme.new" "$dir/$theme"
    echo "Installed $theme to $dir"
  done

  cat <<EOF

Pick a Notwaita theme in your desktop's cursor settings, then log out and in.
On a compositor without a settings app, use "${themes[0]}" as the theme name:

  Hyprland     hl.env("HYPRCURSOR_THEME", "${themes[0]}")
               hl.env("XCURSOR_THEME", "${themes[0]}")
  niri, Biri   cursor { xcursor-theme "${themes[0]}"; }
  Umbriel      [input.cursor]
               theme = "${themes[0]}"
EOF
}

uninstall_themes() {
  local theme found=""
  for theme in "${themes[@]}"; do
    check_not_packaged "$dir/$theme"
  done
  for theme in "${themes[@]}"; do
    if [ -e "$dir/$theme" ] || [ -L "$dir/$theme" ]; then
      run rm -rf "${dir:?}/$theme"
      echo "Removed $dir/$theme"
      found=1
    fi
  done
  [ -n "$found" ] || echo "Nothing to remove in $dir"
}

interactive=""
[ "$#" -gt 0 ] || interactive=1

while [ "$#" -gt 0 ]; do
  case "$1" in
    install | uninstall) action="$1" ;;
    --user) scope="user" ;;
    --system) scope="system" ;;
    --theme) need_value "$@"; color="$2"; shift ;;
    --version) need_value "$@"; version="$2"; shift ;;
    --file) need_value "$@"; archive="$2"; shift ;;
    -h | --help) usage; exit 0 ;;
    *) usage >&2; die "unknown option: $1" ;;
  esac
  shift
done

if [ -n "$interactive" ]; then
  has_terminal || { usage >&2; die "no terminal to ask on, say install or uninstall"; }
  case "$(ask "What do you want to do?" "Install Notwaita" "Uninstall Notwaita")" in
    1) action="install" ;;
    2) action="uninstall" ;;
    *) exit 1 ;;
  esac
  case "$(ask "For whom?" "Only me (~/.icons)" "Every user ($SYSTEM_DIR, needs sudo)")" in
    1) scope="user" ;;
    2) scope="system" ;;
    *) exit 1 ;;
  esac
  case "$(ask "Which color?" "All" "Black" "Gray" "White")" in
    1) color="all" ;;
    2) color="black" ;;
    3) color="gray" ;;
    4) color="white" ;;
    *) exit 1 ;;
  esac
  echo
fi

[ -n "$action" ] || { usage >&2; die "say install or uninstall"; }
scope="${scope:-user}"

case "${color:-all}" in
  all) themes=(Notwaita-Black Notwaita-Gray Notwaita-White) ;;
  black) themes=(Notwaita-Black) ;;
  gray) themes=(Notwaita-Gray) ;;
  white) themes=(Notwaita-White) ;;
  *) die "unknown theme: $color (use black, gray, white or all)" ;;
esac

if [ "$scope" = system ]; then
  dir="$SYSTEM_DIR"
else
  if [ "$(id -u)" -eq 0 ] && [ -n "${SUDO_USER:-}" ]; then
    die "run --user without sudo, or it would install for root"
  fi
  dir="${HOME:?}/.icons"
fi

"${action}_themes"
