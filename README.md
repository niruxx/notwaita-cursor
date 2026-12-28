<p align="center">
  <img src="assets/banner.svg" width="100%" alt="Notwaita: hand-drawn cursors for Linux and Windows">
</p>

<p align="center">
  <a href="https://github.com/niruxx/notwaita-cursor/releases/latest"><img src="https://img.shields.io/github/v/release/niruxx/notwaita-cursor?style=flat-square&color=F7C948&labelColor=1B1B1F" alt="Latest release"></a>
  <a href="https://github.com/niruxx/notwaita-cursor/actions/workflows/build.yml"><img src="https://img.shields.io/github/actions/workflow/status/niruxx/notwaita-cursor/build.yml?branch=main&style=flat-square&labelColor=1B1B1F" alt="Build status"></a>
  <a href="COPYING"><img src="https://img.shields.io/badge/license-LGPL--3.0%20or%20CC--BY--SA--3.0-F7C948?style=flat-square&labelColor=1B1B1F" alt="License: LGPL 3.0 or CC BY-SA 3.0"></a>
</p>

<p align="center">
  <a href="#install-on-linux">Linux</a> ·
  <a href="#set-the-cursor-in-your-compositor">Hyprland, niri, Biri, Umbriel</a> ·
  <a href="#install-on-windows">Windows</a> ·
  <a href="#make-your-own-colors">Your own colors</a>
</p>

Notwaita is a cursor theme inspired by the Adwaita icons from the GNOME Project. It comes in three colors and stays sharp on HiDPI screens.

<img src="assets/black.svg" width="100%" alt="Notwaita Black: black cursors with a white outline">
<img src="assets/gray.svg" width="100%" alt="Notwaita Gray: dark gray cursors with a white outline">
<img src="assets/white.svg" width="100%" alt="Notwaita White: white cursors with a black outline">

## Install on Linux

```bash
curl -fsSLO https://raw.githubusercontent.com/niruxx/notwaita-cursor/main/install.sh
bash install.sh
```

The installer asks what to do, downloads the latest release and checks it before touching anything. You can also tell it directly:

| Command | What it does |
| --- | --- |
| `bash install.sh install --user` | Installs for you, in `~/.icons` |
| `bash install.sh install --system` | Installs for every user, in `/usr/share/icons` (asks for sudo) |
| `bash install.sh uninstall --user` | Removes your copy |
| `bash install.sh uninstall --system` | Removes the copy for every user |

Add `--theme black`, `gray` or `white` for a single color. `bash install.sh --help` lists the rest.

Then pick a Notwaita theme in your desktop's cursor settings, and log out and back in.

<details>
<summary><b>Arch, Fedora and Ubuntu packages</b></summary>

<br>

Download the package from the [latest release](https://github.com/niruxx/notwaita-cursor/releases/latest), then:

```bash
sudo pacman -U ./notwaita-cursor-theme-*.pkg.tar.zst   # Arch
sudo dnf install ./notwaita-cursor-theme-*.rpm         # Fedora
sudo apt install ./notwaita-cursor-theme_*.deb         # Ubuntu
```

To uninstall, remove the `notwaita-cursor-theme` package with the same tool.

</details>

## Set the cursor in your compositor

The theme names are `Notwaita-Black`, `Notwaita-Gray` and `Notwaita-White`.

| Compositor | Format |
| --- | --- |
| [Hyprland](https://hypr.land) | Hyprcursor (vector, sharp at any size), with XCursor for apps that need it |
| [niri](https://github.com/niri-wm/niri) | XCursor |
| [Biri](https://github.com/barrulus/biri) | XCursor |
| [Umbriel](https://github.com/noctalia-dev/umbriel) | XCursor |

### Hyprland

In `~/.config/hypr/hyprland.lua`:

```lua
hl.env("HYPRCURSOR_THEME", "Notwaita-Black")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Notwaita-Black")
hl.env("XCURSOR_SIZE", "24")
```

<details>
<summary>Still using <code>hyprland.conf</code>?</summary>

```ini
env = HYPRCURSOR_THEME,Notwaita-Black
env = HYPRCURSOR_SIZE,24
env = XCURSOR_THEME,Notwaita-Black
env = XCURSOR_SIZE,24
```

</details>

To try it without restarting, run `hyprctl setcursor Notwaita-Black 24`.

### niri and Biri

Both read `~/.config/niri/config.kdl`:

```kdl
cursor {
    xcursor-theme "Notwaita-Black"
    xcursor-size 24
}
```

### Umbriel

In `~/.config/umbriel/config.toml`:

```toml
[input.cursor]
theme = "Notwaita-Black"
size = 24
```

### GTK apps still show the old cursor?

```bash
gsettings set org.gnome.desktop.interface cursor-theme 'Notwaita-Black'
```

## Install on Windows

1. Download `Notwaita-<color>-Windows.zip` from the [latest release](https://github.com/niruxx/notwaita-cursor/releases/latest) and unzip it.
2. Open the folder for the size you want, such as `Notwaita-Black-Regular-Windows`.
3. Right-click `install.inf`, choose **Install** and allow the changes.
4. In the mouse settings that open, pick the Notwaita scheme and click **Apply**.

To uninstall, switch to another scheme and run `uninstall.bat` from the same folder.

<details>
<summary><b>Cursor sizes</b></summary>

<br>

**Hyprcursor:** any size.

**XCursor:** 16, 20, 22, 24, 28, 32, 40, 48, 56, 64, 72, 80, 88 and 96.

**Windows:**

| Size | Regular (× ²⁄₃) | Large (× ⁴⁄₅) | Extra-Large (× 1) |
| ---: | --------------: | ------------: | ----------------: |
|   32 |              22 |            26 |                32 |
|   48 |              32 |            39 |                48 |
|   64 |              43 |            52 |                64 |
|   96 |              64 |            77 |                96 |
|  128 |              86 |           103 |               128 |

</details>

## Make your own colors

You need [Python](https://www.python.org) 3.7 or newer, [Node.js](https://nodejs.org) and [clickgen](https://github.com/ful1e5/clickgen) (`pip install clickgen`).

**1. Get the source**

```bash
git clone https://github.com/niruxx/notwaita-cursor
cd notwaita-cursor
```

**2. Render the images in your colors**

```bash
npx cbmp -d svg -o bitmaps/Notwaita-Gruvbox -bc "#282828" -oc "#EBDBB2" -wc "#000000"
```

`-bc` is the base color, `-oc` the outline and `-wc` the background of the waiting spinner.

**3. Build and install the theme**

```bash
ctgen configs/x.build.toml -d bitmaps/Notwaita-Gruvbox -n Notwaita-Gruvbox -c "Gruvbox Notwaita"
mkdir -p ~/.icons
cp -r themes/Notwaita-Gruvbox ~/.icons/
```

For Windows, use one of the `configs/win_*.build.toml` files in the last step. Add `-s 16 24 32` to choose the sizes yourself.

| Palette | Base | Outline | Spinner background |
| --- | --- | --- | --- |
| Gruvbox | `#282828` | `#EBDBB2` | `#000000` |
| Solarized Dark | `#002b36` | `#839496` | `#000000` |
| Solarized Light | `#839496` | `#002b36` | |
| Dracula | `#282a36` | `#f8f8f2` | |
| Hacker | `#00FE00` | `#000000` | |

<details>
<summary><b>Changing the spinner color too</b></summary>

<br>

The options above can't change the spinner itself (`#FFFF00`), so it stays yellow. To set all four colors, add your theme to `render.json`:

```json
{
  "Notwaita-Pink": {
    "dir": "svg",
    "out": "bitmaps/Notwaita-Pink",
    "colors": [
      { "match": "#00FF00", "replace": "#FF00CC" },
      { "match": "#0000FF", "replace": "#000000" },
      { "match": "#FF0000", "replace": "#FF00CC" },
      { "match": "#FFFF00", "replace": "#FFFFFF" }
    ]
  }
}
```

They are base, outline, spinner background and spinner, in that order. Render with `npx cbmp render.json`, then continue with step 3.

</details>

The Hyprcursor files, Windows zips and Linux packages are built by the [release workflow](.github/workflows/build.yml).

## Credits

This is a continuation of [ful1e5/notwaita-cursor](https://github.com/ful1e5/notwaita-cursor), maintained by [niruxx](https://github.com/niruxx). See the [changelog](CHANGELOG.md) for what changed.

The original [Notwaita](https://gitlab.com/donut2/notwaita-cursor-theme) is by donut2, based on [Adwaita](https://github.com/GNOME/adwaita-icon-theme) by the [GNOME Project](http://www.gnome.org), with inspiration from [DMZ](https://github.com/GalliumOS/dmz-cursor-theme) and [Yaru](https://github.com/ubuntu/yaru). The artwork is also on [Figma](https://www.figma.com/design/pytcdZCnx9NwL6Ao6jFQmb/nowaita?node-id=0-1&t=aeAWgQMBcGylCJyj-1).

Thanks to [MihkelMK](https://github.com/MihkelMK), whose [Hyprcursor pull request](https://github.com/ful1e5/notwaita-cursor/pull/5) to ful1e5's project informed the Hyprland support here.

Licensed under the [LGPL 3.0](LICENSE) or [CC BY-SA 3.0](COPYING_CCBYSA3), whichever you prefer.
