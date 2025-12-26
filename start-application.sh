#!/bin/bash

# ==============================================================================
# Start Application Script (Local Development)
# ==============================================================================
# This script builds and starts the application locally using Docker Compose.
# It uses the local Dockerfiles to build images from source.
#
# Usage:
#   ./start-application.sh

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=======================================${NC}"
echo -e "${BLUE}   Nexus Deploy - Start Application    ${NC}"
echo -e "${BLUE}=======================================${NC}"

# Check for Docker
if ! docker info > /dev/null 2>&1; then
    echo -e "${YELLOW}Error: Docker is not running!${NC}"
    echo "Please start Docker Desktop and try again."
    exit 1
fi

echo -e "${YELLOW}Stopping any running containers...${NC}"
docker-compose -f docker-compose.yml down

echo -e "${YELLOW}Building and starting services...${NC}"
echo "This may take a few minutes the first time."

docker-compose -f docker-compose.yml up --build -d

echo -e "${GREEN}✓ Application started successfully!${NC}"
echo ""
echo -e "Backend API:  ${BLUE}http://localhost:5000${NC}"
echo -e "Frontend App: ${BLUE}http://localhost:3000${NC}"
echo ""
echo -e "${YELLOW}To view logs, run:${NC} docker-compose logs -f"
echo -e "${YELLOW}To stop, run:${NC}      docker-compose down"
