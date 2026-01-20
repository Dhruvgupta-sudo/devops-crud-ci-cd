#!/bin/bash

echo "===== Checking Prerequisites ====="

# 1. Check Docker
if ! command -v docker &> /dev/null
then
    echo "Docker not installed!"
    exit 1
fi

# 2. Check Docker Compose
if ! command -v docker-compose &> /dev/null
then
    echo "Docker Compose not installed!"
    exit 1
fi

echo "Docker & Compose found ✔"

# 3. Clean State
echo "===== Cleaning Previous Setup ====="
docker-compose down -v

# 4. Build & Launch
echo "===== Building Containers ====="
docker-compose up --build -d

# 5. Health Check Logic
echo "===== Waiting for application ====="

sleep 10

# check if nginx container is running
if docker ps | grep nginx
then
  echo "[SUCCESS] Application is live at http://localhost"
else
  echo "[FAILED] Containers not running"
  exit 1
fi
