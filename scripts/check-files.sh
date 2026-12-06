#!/usr/bin/env bash

if [ -f "compose.yaml" ]; then
    echo "Compose file found"
else
    echo "Compose file missing"
fi

if [ -d "scripts" ]; then
    echo "Scripts directory found"
else
    echo "Scripts directory missing"
fi
