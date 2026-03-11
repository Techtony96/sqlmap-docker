#!/bin/bash

# Ensure we are logged in
docker login

# Build amd64 and arm64 platform images
docker buildx build --platform linux/amd64,linux/arm64 -t techtony96/sqlmap:latest --push .
