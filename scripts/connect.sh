#!/bin/bash
# Connect to the running Kali Linux container

set -e

# Check if container is running
if ! docker-compose ps | grep -q "kali-lab.*Up"; then
    echo "================================================"
    echo "  Container is not running!"
    echo "================================================"
    echo ""
    echo "Start it first: ./scripts/start.sh"
    echo ""
    exit 1
fi

echo "================================================"
echo "  Connecting to Kali Linux Container"
echo "================================================"
echo ""

# Connect to the container
docker-compose exec kali /bin/bash
