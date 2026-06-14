#!/bin/bash
set -e

echo "Bootstrapping Monorepo Environment..."

# 1. Install Next.js Frontend Dependencies
if [ -d "apps/web" ]; then
    echo "Installing Next.js dependencies..."
    cd apps/web && npm install
    cd ../..
fi

# 2. Install Python Backend Dependencies
if [ -d "services/directors-dashboard-api" ]; then
    echo "Installing Python FastAPI dependencies..."
    cd services/directors-dashboard-api
    # Ensure pip is up to date
    python -m pip install --upgrade pip
    pip install -r requirements.txt
    cd ../..
fi

echo "Setup complete! Ready to compile."