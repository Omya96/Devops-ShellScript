#!/bin/bash

# Configuration
THRESHOLD=80
HOSTNAME=$(hostname)
LOG_FILE="/var/log/disk_monitor.log"

# Check all real filesystems (excluding tmpfs, devtmpfs, squashfs, overlay)
df -P -x tmpfs -x devtmpfs -x squashfs -x overlay | awk 'NR>1 {print $1, $5, $6}' | while read -r filesystem usage mountpoint; do
    # Strip the '%' sign
    percent=${usage%\%}

    if [ "$percent" -ge "$THRESHOLD" ]; then
        MESSAGE="[ALERT] $(date '+%Y-%m-%d %H:%M:%S') - $HOSTNAME: $mountpoint ($filesystem) is at ${percent}% usage (Threshold: ${THRESHOLD}%)"
        echo "$MESSAGE"
        echo "$MESSAGE" >> "$LOG_FILE"
        
        # Optional: Send email alert (requires mailx/postfix configured)
        # echo "$MESSAGE" | mail -s "Disk Space Alert on $HOSTNAME" admin@example.com
    fi
done
#!/bin/bash

# Configuration
THRESHOLD=80
HOSTNAME=$(hostname)
LOG_FILE="/var/log/disk_monitor.log"

# Check all real filesystems (excluding tmpfs, devtmpfs, squashfs, overlay)
df -P -x tmpfs -x devtmpfs -x squashfs -x overlay | awk 'NR>1 {print $1, $5, $6}' | while read -r filesystem usage mountpoint; do
    # Strip the '%' sign
    percent=${usage%\%}

    if [ "$percent" -ge "$THRESHOLD" ]; then
        MESSAGE="[ALERT] $(date '+%Y-%m-%d %H:%M:%S') - $HOSTNAME: $mountpoint ($filesystem) is at ${percent}% usage (Threshold: ${THRESHOLD}%)"
        echo "$MESSAGE"
        echo "$MESSAGE" >> "$LOG_FILE"
        
        # Optional: Send email alert (requires mailx/postfix configured)
        # echo "$MESSAGE" | mail -s "Disk Space Alert on $HOSTNAME" admin@example.com
    fi
done

