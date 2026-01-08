#!/bin/bash
# Stop the Kali Linux container

set -e

echo "================================================"
echo "  Stopping Kali Linux Container"
echo "================================================"
echo ""

# Stop the container
docker-compose down

echo ""
echo "Container stopped successfully!"
echo ""
echo "Your data is preserved in the ./data directory"
echo "To start again: ./scripts/start.sh"
echo ""
