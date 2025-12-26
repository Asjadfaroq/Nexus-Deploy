@echo off
REM ==============================================================================
REM Start Application Script (Windows)
REM ==============================================================================
REM This script builds and starts the application locally using Docker Compose.

echo =======================================
echo    Nexus Deploy - Start Application    
echo =======================================

REM Check for Docker
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Docker is not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)

echo Stopping any running containers...
docker-compose -f docker-compose.yml down

echo Building and starting services...
echo This may take a few minutes the first time.

docker-compose -f docker-compose.yml up --build -d

echo.
echo ---------------------------------------
echo  Application started successfully!
echo ---------------------------------------
echo.
echo Backend API:  http://localhost:5000
echo Frontend App: http://localhost:3000
echo.
echo To view logs, run: docker-compose logs -f
echo To stop, run:      docker-compose down
echo.
pause
