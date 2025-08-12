#!/bin/bash
# Render build script

# Install dependencies
pip install -r requirements.txt

# Create necessary directories
mkdir -p temp data

echo "Build completed successfully!"
