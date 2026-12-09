#!/bin/sh

set -e

echo "1. Checking for running Docker daemon..."

# Check if dockerd is running and stop it
if pgrep dockerd >/dev/null 2>&1; then
    echo "Docker daemon is running. Stopping it..."
    pkill dockerd
    # Wait until it's fully stopped
    while pgrep dockerd >/dev/null 2>&1; do
        sleep 1
    done
    echo "Docker daemon stopped."
else
    echo "No Docker daemon running."
fi

echo "2. Installing nano and docker..."

apk update
apk add --no-cache nano docker

echo "3. Updating /root/.profile to start Docker if installed..."

PROFILE_FILE="/root/.profile"

# Add logic only if not already present
if ! grep -q "Start Docker daemon if installed" "$PROFILE_FILE" 2>/dev/null; then
    cat <<'EOF' >> "$PROFILE_FILE"

# Start Docker daemon if installed
if command -v dockerd >/dev/null 2>&1; then
    if ! pgrep dockerd >/dev/null 2>&1; then
        echo "Starting Docker daemon..."
	echo "To see all daemon ids- pgrep -x dockerd"
	echo "To kill all daemon process- killall dockerd"
        nohup dockerd >/var/log/dockerd.log 2>&1 &
    fi
fi

EOF
    echo "Docker auto-start logic added to /root/.profile"
else
    echo "Docker auto-start logic already present in /root/.profile"
fi

echo "Done. Please exit and restart wsl"
