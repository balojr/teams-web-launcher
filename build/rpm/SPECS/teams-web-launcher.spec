Name:           teams-web-launcher
Version:        1.0.0
Release:        1%{?dist}
Summary:        Launcher for Microsoft Teams Web

License:        MIT
URL:            https://teams.live.com/v2/
Source0:        %{name}-%{version}.tar.gz
BuildArch:      noarch
Requires:       python3
Requires:       python3-gobject
Requires:       gtk3
Requires:       (webkit2gtk4.1 or webkit2gtk4.0)
Recommends:     libnotify

%description
Launches Microsoft Teams Web in an embedded GTK/WebKit desktop window,
without opening an external browser.

%prep
%autosetup

%build
# Nothing to build

%install
install -d %{buildroot}%{_bindir}
install -d %{buildroot}%{_datadir}/applications

install -m 0755 app/teams-web-launcher %{buildroot}%{_bindir}/teams-web-launcher
install -m 0644 app/teams-web-launcher.desktop %{buildroot}%{_datadir}/applications/teams-web-launcher.desktop

%post
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database %{_datadir}/applications >/dev/null 2>&1 || :
fi

%postun
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database %{_datadir}/applications >/dev/null 2>&1 || :
fi

%files
%license LICENSE
%doc README.md
%{_bindir}/teams-web-launcher
%{_datadir}/applications/teams-web-launcher.desktop

%changelog
* Thu Mar 26 2026 Teams Web Launcher Maintainers <noreply@example.com> - 1.0.0-1
- Initial package

