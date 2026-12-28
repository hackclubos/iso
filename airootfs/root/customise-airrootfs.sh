#!/usr/bin/env bash
set -e -u

# Create the autologin group and liveuser account safely
groupadd -r autologin
useradd -m -G wheel,autologin -s /bin/bash liveuser

# Remove password so LightDM autologin and sudo work seamlessly
passwd -d liveuser

