# Secure-CRUD

## Overview
Multi-container CRUD system using:
- Node.js
- MongoDB
- Nginx Reverse Proxy
- Docker Compose

## Architecture
Browser → Nginx → Node App → MongoDB

## Run Project

chmod +x deploy.sh
./deploy.sh

## Endpoints

GET    /tasks
POST   /tasks
PUT    /tasks/:id
DELETE /tasks/:id

## Features
- Private network
- Only nginx exposed
- Persistent volume
- Non-root container


## CI/CD
GitHub Actions is enabled for Docker image build and push.
