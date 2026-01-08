#!/bin/bash
# Rebuild the Kali Linux image from scratch

set -e

echo "================================================"
echo "  Rebuilding Kali Linux Image"
echo "================================================"
echo ""
echo "This will:"
echo "  1. Stop the current container"
echo "  2. Remove the old image"
echo "  3. Build a fresh image from scratch"
echo ""
read -p "Continue? (y/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

echo ""
echo "Stopping container..."
docker-compose down

echo ""
echo "Removing old image..."
docker rmi custom-kali:latest 2>/dev/null || true

echo ""
echo "Building new image..."
docker-compose build --no-cache

echo ""
echo "================================================"
echo "  Rebuild Complete!"
echo "================================================"
echo ""
echo "Start container: ./scripts/start.sh"
echo ""
