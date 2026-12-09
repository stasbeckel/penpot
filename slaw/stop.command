#!/bin/bash
# Stops slaw@. Your files stay (they live in Docker volumes).
cd "$(dirname "$0")" && docker compose stop
