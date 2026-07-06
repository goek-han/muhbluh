#!/bin/bash

set -ouex pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
dnf install -y wireshark
dnf install -y clamav clamav-freshclam clamav-update clamd
dnf install -y rkhunter
# dnf install -y ufw ufw-kde
dnf remove -y nfs-utils
dnf remove -y rpcbind
dnf remove -y telnet
dnf remove -y ftp
dnf remove -y rsh-server

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

# systemctl enable podman.socket

# install nix
# from https://fedoraproject.org/wiki/Changes/Nix_package_tool#How_To_Test
mkdir -p /nix

# install additional dev tools
dnf install -y @development-tools
dnf5 install -y python3-wheel python3-devel python3-netifaces
