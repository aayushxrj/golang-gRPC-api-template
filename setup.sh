#!/bin/bash

# Get current folder name as project name
PROJECT_NAME=$(basename "$PWD")

echo "Setting up Golang Monolithic GRPC API boilerplate in '$PROJECT_NAME'..."

# If golang-grpc-api-template exists as a submodule, remove it properly
if [ -d "golang-grpc-api-template" ]; then
    echo "Removing potential submodule golang-grpc-api-template..."
    git submodule deinit -f golang-grpc-api-template 2>/dev/null || true
    git rm -f golang-grpc-api-template 2>/dev/null || true
    rm -rf .git/modules/golang-grpc-api-template 2>/dev/null || true
    rm -rf golang-grpc-api-template
fi

# Create main folders and subfolders
mkdir -p cmd/grpcapi/binaries
mkdir -p cert
mkdir -p data
mkdir -p internals/api/{handlers,interceptors}
mkdir -p internals/models
mkdir -p internals/repository/db
mkdir -p pkg/utils
mkdir -p proto/{gen,validate}

# Create essential files
touch cmd/grpcapi/.env
touch cmd/grpcapi/server.go
touch internals/api/handlers/server_struct.go
touch internals/repository/db/dbconnect.go
touch pkg/utils/error_handler.go

# Initialize Go module using the current folder name
go mod init github.com/aayushxrj/$PROJECT_NAME

# Initialize new Git repository
echo "Initializing a fresh Git repository..."
git init
git add .
git commit -m "Initialise project structure"

echo "Project '$PROJECT_NAME' has been created and initial commit made successfully!"