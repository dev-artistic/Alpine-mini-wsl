#!/bin/sh

set -e

echo "=== Alpine User Setup ==="

# Ask for username
printf "Enter new username: "
read USERNAME

# Validate username
if id "$USERNAME" >/dev/null 2>&1; then
    echo "User already exists!"
    exit 1
fi

# Ask for password
printf "Enter password: "
stty -echo
read PASSWORD
stty echo
echo

printf "Confirm password: "
stty -echo
read PASSWORD2
stty echo
echo

if [ "$PASSWORD" != "$PASSWORD2" ]; then
    echo "Passwords do not match!"
    exit 1
fi

echo "Creating user..."
adduser -D "$USERNAME"

echo "Setting password..."
echo "$USERNAME:$PASSWORD" | chpasswd

echo "Installing sudo (if not installed)..."
apk add --no-cache sudo

echo "Adding user to wheel group..."
addgroup "$USERNAME" wheel

echo "Configuring sudo access..."
if ! grep -q "%wheel ALL=(ALL) ALL" /etc/sudoers; then
    echo "%wheel ALL=(ALL) ALL" >> /etc/sudoers
fi

echo "Setting default user for WSL..."
cat <<EOF > /etc/wsl.conf
[user]
default=$USERNAME
EOF

echo "User setup complete!"
echo "Restart WSL with: wsl --shutdown"
echo "Then reopen to login as $USERNAME"
