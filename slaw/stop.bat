@echo off
rem Stops slaw@. Your files stay (they live in Docker volumes).
cd /d "%~dp0"
docker compose stop
