#!/bin/bash
# Show status of the Kali Linux container

set -e

echo "================================================"
echo "  Kali Linux Container Status"
echo "================================================"
echo ""

# Check if container exists
if docker-compose ps | grep -q "kali-lab"; then
    echo "Container status:"
    docker-compose ps
    echo ""

    # Show resource usage if running
    if docker-compose ps | grep -q "kali-lab.*Up"; then
        echo "Resource usage:"
        docker stats kali-lab --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}\t{{.BlockIO}}"
        echo ""
    fi
else
    echo "Container does not exist."
    echo "Build it first: ./scripts/build.sh"
    echo ""
fi

# Show data directory sizes
echo "Data directory sizes:"
du -sh data/*/ 2>/dev/null || echo "No data yet"
echo ""

echo "================================================"
