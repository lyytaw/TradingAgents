#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

if [ ! -d ".venv" ]; then
  echo "Creating virtual environment..."
  uv sync
fi

if [ ! -f ".env" ]; then
  echo "No .env file found. Copying .env.example..."
  cp .env.example .env
  echo "Please edit .env to add your API keys before running."
  exit 1
fi

echo "Starting TradingAgents CLI..."
uv run python -m cli.main
