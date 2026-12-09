#!/bin/bash
# Starts slaw@. on this Mac (needs Docker Desktop running), then opens it.
cd "$(dirname "$0")" || exit 1
if ! docker info >/dev/null 2>&1; then
  echo "Docker Desktop is not running. Open Docker Desktop, wait for it to start, and run this again."
  read -r -p "Press Enter to close" _; exit 1
fi
if [ ! -f .env ]; then
  echo "SLAW_SECRET_KEY=$(LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 64)" > .env
fi
docker compose pull && docker compose up -d || { read -r -p "Something failed. Press Enter to close" _; exit 1; }
echo "Waiting for slaw@. to start..."
for _ in $(seq 1 60); do
  curl -fs http://localhost:9001/ >/dev/null 2>&1 && break
  sleep 3
done
open http://localhost:9001/
