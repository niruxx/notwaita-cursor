%{!?pkgver: %global pkgver 2026.12.28}

Name:           notwaita-cursor-theme
Version:        %{pkgver}
Release:        1
Summary:        Cursor theme inspired by Adwaita, in black, gray and white
License:        LGPL-3.0-or-later
URL:            https://github.com/niruxx/notwaita-cursor
Source0:        %{url}/releases/download/%{version}/Notwaita.tar.xz
BuildArch:      noarch

%description
Notwaita is a cursor theme inspired by the Adwaita icons from the GNOME
Project. This package installs the Black, Gray and White themes.

%prep
%setup -q -c

%build

%install
install -d %{buildroot}%{_datadir}/icons
cp -a Notwaita-Black Notwaita-Gray Notwaita-White %{buildroot}%{_datadir}/icons/

%files
%license LICENSE COPYING
%{_datadir}/icons/Notwaita-Black
%{_datadir}/icons/Notwaita-Gray
%{_datadir}/icons/Notwaita-White
