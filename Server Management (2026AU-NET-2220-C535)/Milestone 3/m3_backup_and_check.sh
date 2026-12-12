#!/usr/bin/env bash
# NET2220 Milestone 3 - Backup and health checks

BUCKET="${BACKUP_BUCKET:-}"
if [[ -z "$BUCKET" ]]; then
    echo "FAIL - set BACKUP_BUCKET before running" >&2
    exit 1
fi
SOURCE="/srv/courselab"
STAMP=$(date -u +%Y%m%dT%H%M%SZ)
DEST="s3://$BUCKET/linux/$STAMP/"
MIN_FREE=10
FAILED=0

id; hostname; date

# Perform dated backup using the instance role
if sudo aws s3 cp "$SOURCE" "$DEST" --recursive; then
    echo "Backup: PASS - $DEST"
else
    echo "Backup: FAIL - S3 upload failed"
    FAILED=1
fi

# Check service availability
for service in nginx sshd; do
    if systemctl is-active --quiet "$service"; then
        echo "$service: PASS - running"
    else
        echo "$service: FAIL - not running"
        FAILED=1
    fi
done

# Check available filesystem space
check_disk() {
    local used
    used=$(df -P "$1" | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

    if [[ "$used" =~ ^[0-9]+$ ]] &&
       (( 100 - used >= MIN_FREE )); then
        echo "Disk $1: PASS - $((100-used))% free"
    else
        echo "Disk $1: FAIL - insufficient or unverified space"
        FAILED=1
    fi
}

check_disk /

# Verify the data volume is actually mounted
if findmnt --mountpoint /srv/data >/dev/null; then
    check_disk /srv/data
else
    echo "FAIL - /srv/data is not mounted"
    FAILED=1
fi

# Report listening TCP ports
ss -ltn

# Overall result
if (( FAILED == 0 )); then
    echo "PASS - backup and health checks successful"
    exit 0
else
    echo "FAIL - one or more checks failed"
    exit 1
fi
