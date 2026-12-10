#!/bin/bash

set -ouex pipefail

# system_files/ aus dem Repository ins Image kopieren (Template-Standard)
cp -avf "/ctx/system_files"/. /

### COSMIC installieren
# Offizielle Fedora-Paketgruppe (NICHT "cosmic-desktop", das ist ein COPR-Paket)
dnf5 -y group install cosmic-desktop-environment --skip-broken

# Optional, falls die Gruppe unerwünschte Zusatzprogramme mitbringt
# (im Build-Log nachsehen; Bazzite setzt auf Flatpaks):
# dnf5 group install -y cosmic-desktop-environment --exclude=firefox,libreoffice*

### Display Manager: SDDM behalten, cosmic-greeter nicht verwenden
systemctl disable cosmic-greeter.service greetd.service || true
# systemctl enable sddm.service

# Kontrolle im Build-Log: muss auf sddm.service zeigen
# ls -l /etc/systemd/system/display-manager.service || true

dnf5 clean all

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

systemctl enable podman.socket
