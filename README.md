# Teams Web Launcher for Linux

This project creates Linux packages that launch Microsoft Teams Web (`https://teams.live.com/v2/`) as an app-style desktop entry.

After install, you get:

- Command: `teams-web-launcher`
- App menu entry: `Teams Web`

## Before you start

1. Open a terminal.
2. Go to this project folder.

```bash
cd /teams
```

3. Make scripts executable (run once):

```bash
chmod +x app/teams-web-launcher scripts/build-packages.sh scripts/validate-packages.sh
```

## Install build tools (easy copy/paste)

Use the command set for your distro.

### Ubuntu / Debian / Kali (.deb)

```bash
sudo apt update
sudo apt install -y dpkg-dev desktop-file-utils xdg-utils
```

### Fedora (.rpm)

```bash
sudo dnf install -y rpm-build desktop-file-utils xdg-utils
```

### RHEL / Rocky / AlmaLinux (.rpm)

```bash
sudo dnf install -y rpm-build desktop-file-utils xdg-utils
```

## Build packages

Build version `1.0.0`:

```bash
./scripts/build-packages.sh 1.0.0
```

Build files are saved in `dist/`.

List what was built:

```bash
ls -lh dist/
```

Note: The build script skips formats whose tools are missing (for example, it skips `.deb` if `dpkg-deb` is not installed).

## Quick validation (recommended)

Run this before installing:

```bash
./scripts/validate-packages.sh
```

This checks:

- A browser can be found
- The launch command resolves
- The desktop file format is valid (if `desktop-file-validate` exists)

## Install the package

### Install `.deb` (Ubuntu / Debian / Kali)

```bash
sudo apt install ./dist/teams-web-launcher_1.0.0_all.deb
```

### Install `.rpm` (Fedora / RHEL / Rocky / AlmaLinux)

```bash
sudo dnf install ./dist/teams-web-launcher-1.0.0-1*.noarch.rpm
```

## Launch Teams Web

You can launch either way:

```bash
teams-web-launcher
```

Or open your app menu and click **Teams Web**.

## Uninstall

### Ubuntu / Debian / Kali

```bash
sudo apt remove teams-web-launcher
```

### Fedora / RHEL / Rocky / AlmaLinux

```bash
sudo dnf remove teams-web-launcher
```

## Troubleshooting

### Build says `Missing required tool: dpkg-deb`

Install Debian build tools:

```bash
sudo apt install -y dpkg-dev
```

### Build says `Skipping .rpm build (missing tool: rpmbuild)`

Install RPM build tools:

```bash
sudo dnf install -y rpm-build
```

### Launcher says no suitable browser found

Install a browser (for app-style mode, Chromium-based browsers work best):

```bash
sudo dnf install -y chromium
```

or on Debian/Ubuntu/Kali:

```bash
sudo apt install -y chromium-browser
```

## Notes

- This project does not bundle a browser.
- Chromium-based browsers open in app-window mode.
- Other browsers may open Teams in a normal browser window.
- The icon uses the system `web-browser` icon.

