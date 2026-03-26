# Teams Web Launcher for Linux

This project creates Linux packages that launch Microsoft Teams Web (`https://teams.live.com/v2/`) as a standalone desktop app window.

It does not call Chrome/Firefox/Edge to open a browser tab. It uses an embedded GTK/WebKit app window.

After install, you get:

- Command: `teams-web-launcher`
- App menu entry: `Teams Web`

Built-in app features:

- Minimize-to-tray behavior (tray icon menu includes show/hide and quit)
- Persistent window/session state across launches
- Optional desktop notifications when libnotify is installed

## Before you start

1. Open a terminal.
2. Go to this project folder.

```bash
cd /home/martin/Documents/malware/teams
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
sudo apt install -y dpkg-dev desktop-file-utils python3 python3-gi gir1.2-gtk-3.0 gir1.2-webkit2-4.1
```

### Fedora (.rpm)

```bash
sudo dnf install -y rpm-build desktop-file-utils python3 python3-gobject gtk3 webkit2gtk4.1
```

### RHEL / Rocky / AlmaLinux (.rpm)

```bash
sudo dnf install -y rpm-build desktop-file-utils python3 python3-gobject gtk3 webkit2gtk4.1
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

- GTK/WebKit runtime can be loaded
- The embedded runtime mode resolves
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

### Optional launch flags

```bash
teams-web-launcher --enable-notifications
teams-web-launcher --disable-tray
teams-web-launcher --reset-state
```

What they do:

- `--enable-notifications`: enables libnotify notifications if available
- `--disable-tray`: closes app fully when you click close (no tray minimize)
- `--reset-state`: clears saved window/session state before launch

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

### Launcher fails with GTK/WebKit runtime errors

Install missing runtime packages and retry:

```bash
sudo dnf install -y python3 python3-gobject gtk3 webkit2gtk4.1
```

or on Debian/Ubuntu/Kali:

```bash
sudo apt install -y python3 python3-gi gir1.2-gtk-3.0 gir1.2-webkit2-4.1
```

### Notifications do not appear

Install libnotify runtime:

```bash
sudo dnf install -y libnotify
```

or on Debian/Ubuntu/Kali:

```bash
sudo apt install -y gir1.2-notify-0.7
```

Then run with:

```bash
teams-web-launcher --enable-notifications
```

## Notes

- This project does not bundle a browser.
- This project opens Teams in an embedded WebKit app window.
- Runtime packages are installed through your distro package manager.
- State is stored in `~/.config/teams-web-launcher/state.json`.
- The icon uses the system `web-browser` icon.

