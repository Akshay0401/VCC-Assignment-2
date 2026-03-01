#!/bin/bash

# ─────────────────────────────────────────────────────────────
# startup.sh
# This script runs automatically when each VM boots up.
# It installs Apache web server and creates a simple HTML page.
# Attach this as the startup script in the Instance Template.
# ─────────────────────────────────────────────────────────────

# Update the package list
apt-get update -y

# Install Apache web server
apt-get install -y apache2

# Make sure Apache starts automatically on reboot
systemctl enable apache2

# Start Apache right now
systemctl start apache2

# Create a simple HTML page so we can verify the VM is running
# $(hostname) prints the name of this specific VM instance
echo '<html>
<head><title>GCP VM Assignment</title></head>
<body>
  <h1>Hello from VM: '"$(hostname)"'</h1>
  <p>This VM is part of the web-server-group managed instance group.</p>
  <p>Auto-scaling is active: min=1, max=3, CPU threshold=60%</p>
</body>
</html>' > /var/www/html/index.html
