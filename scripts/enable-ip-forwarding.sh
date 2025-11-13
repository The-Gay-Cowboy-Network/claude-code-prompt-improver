#!/bin/bash

# Script to enable IP forwarding for Tailscale
# This is required for using Tailscale as a subnet router or exit node

set -e

echo "Enabling IP forwarding for IPv4 and IPv6..."

# Enable IPv4 forwarding
echo 'net.ipv4.ip_forward = 1' | sudo tee -a /etc/sysctl.d/99-tailscale.conf

# Enable IPv6 forwarding
echo 'net.ipv6.conf.all.forwarding = 1' | sudo tee -a /etc/sysctl.d/99-tailscale.conf

# Apply the settings
sudo sysctl -p /etc/sysctl.d/99-tailscale.conf

echo "IP forwarding has been enabled successfully!"
echo "Settings have been saved to /etc/sysctl.d/99-tailscale.conf"
