#!/bin/bash
# Update all packages in the Kali Linux container

set -e

echo "================================================"
echo "  Updating Kali Linux Packages"
echo "================================================"
echo ""

# Check if container is running
if ! docker-compose ps | grep -q "kali-lab.*Up"; then
    echo "Starting container..."
    docker-compose up -d
    sleep 5
fi

# Update packages
docker-compose exec kali bash -c "apt-get update && apt-get upgrade -y && apt-get dist-upgrade -y && apt-get autoremove -y && apt-get clean"

echo ""
echo "================================================"
echo "  Update Complete!"
echo "================================================"
echo ""
