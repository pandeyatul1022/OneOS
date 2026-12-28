# OneOS

An Arch Linux based distribution with KDE Plasma, custom branding
and a graphical installer (Calamares). This is a learning project.

## Features
- OneOS wallpaper, logo, boot splash and installer branding
- zram, firewalld enabled, SSH server off in the ISO
- Installs to disk (UEFI)

## Screenshots

### Installer
![OneOS installer](screenshots/oneos-installer.png)

### Application menu
![OneOS application menu](screenshots/oneos-menu.png)

### Desktop
![OneOS desktop](screenshots/oneos-desktop-screen.png)

### Lock screen
![OneOS lock screen](screenshots/oneos-lock-screen.png)

## Status
Version 2.0. Tested only in VMware Workstation, not on real hardware.

## Build (on Arch Linux)
1. Build `calamares` from the AUR and add it to a local repo named `oneos`.
2. Set that repo path in `pacman.conf`.
3. `sudo mkarchiso -v -w work -o out .`
