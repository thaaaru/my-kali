#!/bin/bash
# Start the Kali Linux container

set -e

echo "================================================"
echo "  Starting Kali Linux Container"
echo "================================================"
echo ""

# Start the container
docker-compose up -d

echo ""
echo "Container started successfully!"
echo ""
echo "To connect: ./scripts/connect.sh"
echo "To stop: ./scripts/stop.sh"
echo ""
