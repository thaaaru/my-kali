#!/bin/bash
# Build the custom Kali Linux Docker image

set -e

echo "================================================"
echo "  Building Custom Kali Linux Docker Image"
echo "================================================"
echo ""
echo "This will take 15-30 minutes depending on your"
echo "internet connection and system performance."
echo ""

# Build the image
docker-compose build

echo ""
echo "================================================"
echo "  Build Complete!"
echo "================================================"
echo ""
echo "Next steps:"
echo "  1. Start container: ./scripts/start.sh"
echo "  2. Connect to it: ./scripts/connect.sh"
echo ""
