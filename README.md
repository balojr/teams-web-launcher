# Teams Web Launcher for Linux

This project builds Linux packages that add an app-style launcher for Microsoft Teams Web:

- URL: https://teams.live.com/v2/
- Binary: `teams-web-launcher`
- Desktop entry: `Teams Web`

It produces:

- `.deb` package for Debian/Ubuntu/Kali (`apt install ./file.deb`)
- `.rpm` package for Fedora/RHEL/openSUSE (`dnf install ./file.rpm`)

## What gets installed

- `/usr/bin/teams-web-launcher`
- `/usr/share/applications/teams-web-launcher.desktop`

The launcher prefers app-window mode on Chromium-based browsers and falls back to a normal browser window where needed.

## Build requirements

- Bash
- `dpkg-deb` (for `.deb`)
- `rpmbuild` and `tar` (for `.rpm`)
- Optional: `desktop-file-utils` (for desktop file validation)

## Build packages

```bash
chmod +x scripts/build-packages.sh scripts/validate-packages.sh app/teams-web-launcher
./scripts/build-packages.sh 1.0.0
```

Artifacts are written to `dist/`.

## Validate launcher and desktop entry

```bash
./scripts/validate-packages.sh
```

## Install

Debian/Ubuntu/Kali:

```bash
sudo apt install ./dist/teams-web-launcher_1.0.0_all.deb
```

Fedora/RHEL:

```bash
sudo dnf install ./dist/teams-web-launcher-1.0.0-1.noarch.rpm
```

## Uninstall

Debian/Ubuntu/Kali:

```bash
sudo apt remove teams-web-launcher
```

Fedora/RHEL:

```bash
sudo dnf remove teams-web-launcher
```

## Notes

- This package does not bundle a browser.
- It relies on an installed browser or `xdg-open`.
- Icon uses the system `web-browser` icon to avoid bundling trademarked assets.

