.PHONY: help build start stop connect status update rebuild backup clean

# Default target
help:
	@echo "================================================"
	@echo "  Custom Kali Linux Docker - Make Commands"
	@echo "================================================"
	@echo ""
	@echo "Available commands:"
	@echo "  make build      - Build the Docker image"
	@echo "  make start      - Start the container"
	@echo "  make stop       - Stop the container"
	@echo "  make connect    - Connect to running container"
	@echo "  make status     - Show container status"
	@echo "  make update     - Update packages in container"
	@echo "  make rebuild    - Rebuild image from scratch"
	@echo "  make backup     - Backup all data"
	@echo "  make clean      - Clean up Docker resources"
	@echo ""

# Build the Docker image
build:
	@./scripts/build.sh

# Start the container
start:
	@./scripts/start.sh

# Stop the container
stop:
	@./scripts/stop.sh

# Connect to the running container
connect:
	@./scripts/connect.sh

# Show container status
status:
	@./scripts/status.sh

# Update packages in container
update:
	@./scripts/update.sh

# Rebuild image from scratch
rebuild:
	@./scripts/rebuild.sh

# Backup all data
backup:
	@./scripts/backup.sh

# Clean up Docker resources
clean:
	@echo "Cleaning up Docker resources..."
	@docker-compose down -v
	@docker system prune -f
	@echo "Cleanup complete!"
