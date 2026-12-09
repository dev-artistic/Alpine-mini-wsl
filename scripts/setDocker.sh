#!/bin/sh

set -e

echo "Updating package index..."
apk update

echo "Installing nano..."
apk add nano

echo "Installing openrc..."
apk add openrc

echo "Installing Docker..."
apk add docker

echo "Adding current user to docker group..."
addgroup ${USER} docker || true

echo "Enabling Docker service..."
rc-update add docker default || true

echo "Creating startup script..."
cat << 'EOF' > /usr/local/bin/start-docker.sh
#!/bin/sh

# Start Docker daemon if not running
if ! pgrep dockerd > /dev/null; then
    echo "Starting Docker..."
    dockerd > /var/log/dockerd.log 2>&1 &
fi
EOF

chmod +x /usr/local/bin/start-docker.sh

echo "Configuring WSL to run startup script..."
cat << 'EOF' > /etc/wsl.conf
[boot]
command=/usr/local/bin/start-docker.sh
EOF

echo "Setup complete!"
echo "Restart WSL with: wsl --shutdown"
