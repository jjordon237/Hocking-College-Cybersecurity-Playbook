#!/usr/bin/env bash
# NET2220 Milestone 2: read-only checks for Amazon Linux 2023.
# Review every line, then run: bash m2_health.sh
# This reports current state. It does not install, start, stop, or repair anything.

printf '\nIdentity, hostname, and date\n'
id
hostname
date

printf '\nService state: active means running; other output needs review\n'
for service in nginx sshd; do
    printf '\n%s:\n' "$service"
    systemctl is-active "$service"
done

printf '\nFree space on the root filesystem\n'
df -h /

printf '\nData-volume mount and free space\n'
# Require /srv/data itself to be a mount point. Otherwise df could show root space.
if findmnt --mountpoint /srv/data > /dev/null; then
    findmnt --mountpoint /srv/data --output SOURCE,FSTYPE,TARGET
    df -h /srv/data
else
    printf 'WARNING: /srv/data is not mounted. Its data-volume free space is unverified.\n'
fi

printf '\nListening TCP ports\n'
ss -ltn

printf '\nReview the output above. Listening ports alone do not prove remote access.\n'
