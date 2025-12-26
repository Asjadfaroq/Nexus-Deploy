# 🚀 Nexus Deploy - Production Deployment Guide

Welcome to the **Nexus Deploy** production guide. This document outlines the streamlined process for deploying your application to **WSL (Windows Subsystem for Linux)**, **Linux Servers**, or **Windows** environments.

---

## ⚡ Quick Start

### 🐧 WSL & Linux Deployment

The `deploy.sh` automation script handles everything: checking Docker, pulling images, and starting services.

```bash
# 1. Navigate to the project
cd /path/to/nexus-deploy

# 2. Run the deployment script
./deploy.sh
```

**That's it!** The script automates the entire lifecycle:
- ✅ Verifies Docker & Docker Compose
- ✅ Pulls latest images (`asjidfarooq/nexus-deploy-backend` & `frontend`)
- ✅ Starts the application stack
- ✅ Performs health checks

### 🪟 Windows (PowerShell)

For native Windows users without WSL:

```powershell
# Run the PowerShell automation script
.\deploy.ps1
```

---

## � Command Reference

Manage your application lifecycle with simple commands.

| Action | WSL / Linux | Windows PowerShell |
| :--- | :--- | :--- |
| **Start / Update** | `./deploy.sh` | `.\deploy.ps1` |
| **Stop** | `./deploy.sh stop` | `.\deploy.ps1 -Stop` |
| **Restart** | `./deploy.sh restart` | `.\deploy.ps1 -Restart` |
| **View Logs** | `./deploy.sh logs` | `.\deploy.ps1 -Logs` |
| **Check Status** | `./deploy.sh status` | `.\deploy.ps1 -Status` |
| **Clean Up** | `./deploy.sh cleanup` | `.\deploy.ps1 -Cleanup` |

---

## 🌐 Access Points

Once deployed, your application services are available at:

- **Frontend Application**: [http://localhost:3000](http://localhost:3000)
- **Backend API**: [http://localhost:5000](http://localhost:5000)
- **API Health Check**: [http://localhost:5000/api/health](http://localhost:5000/api/health)

---

## 🔄 CI/CD Automation

This project is fully integrated with **GitHub Actions** for continuous delivery.

1.  **Push Changes**: Commit and push code to the `main` branch.
2.  **Auto-Build**: GitHub Actions automatically runs tests and builds new Docker images.
3.  **Update Deployment**: Run the update command on your server/local machine:

    ```bash
    ./deploy.sh update
    ```

---

## 🛠️ Troubleshooting & Manual Control

If you need to debug or run commands manually, here are the direct Docker Compose operations.

**Check Service Logs:**
```bash
docker-compose -f docker-compose.prod.yml logs -f
```

**Verify Containers:**
```bash
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
```

**Common Issues:**
- **Port Conflicts**: Ensure ports `3000` and `5000` are free.
- **Docker Daemon**: Ensure Docker Desktop is running.
- **Permissions**: If scripts fail, run `chmod +x deploy.sh`.

---

## � Production Architecture

The stack runs on **Docker Compose** (`docker-compose.prod.yml`) using optimized production images:

- **Backend**: `asjidfarooq/nexus-deploy-backend:latest` (Node.js/Express)
- **Frontend**: `asjidfarooq/nexus-deploy-frontend:latest` (React/Vite/Nginx)
- **Network**: `app-network` (Bridge mode)
