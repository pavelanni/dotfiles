# Go project best practices

A checklist and guidelines for starting new Go projects based on industry standards and community best practices.

## Core infrastructure

### 1. Version management with Git tags

Embed version information using ldflags at build time.

**Implementation**:

```go
// cmd/version.go
package cmd

var (
    Version   = "dev"
    Commit    = "unknown"
    BuildDate = "unknown"
)

func VersionInfo() string {
    return fmt.Sprintf("app version %s\nBuilt: %s\nCommit: %s",
        Version, BuildDate, Commit)
}
```

**Makefile**:

```makefile
VERSION?=$(shell git describe --tags --always --dirty 2>/dev/null || echo "dev")
COMMIT?=$(shell git rev-parse --short HEAD 2>/dev/null || echo "unknown")
BUILD_DATE?=$(shell date -u '+%Y-%m-%d_%H:%M:%S_UTC')

LDFLAGS=-ldflags "\
    -X 'github.com/user/project/cmd.Version=$(VERSION)' \
    -X 'github.com/user/project/cmd.Commit=$(COMMIT)' \
    -X 'github.com/user/project/cmd.BuildDate=$(BUILD_DATE)'"
```

**Usage**:

```bash
# Tag a release
git tag -a v1.0.0 -m "Release v1.0.0"

# Build with version info
make build
./build/app --version
```

### 2. GoReleaser for multi-platform builds

Use GoReleaser for automated, reproducible releases across multiple platforms.

**Installation**:

```bash
# macOS
brew install goreleaser

# Linux
echo 'deb [trusted=yes] https://repo.goreleaser.com/apt/ /' | sudo tee /etc/apt/sources.list.d/goreleaser.list
sudo apt update
sudo apt install goreleaser
```

**Minimal .goreleaser.yaml**:

```yaml
version: 2

builds:
  - binary: myapp
    main: ./cmd/myapp
    env:
      - CGO_ENABLED=0
    goos:
      - linux
      - darwin
    goarch:
      - amd64
      - arm64
    ldflags:
      - -s -w
      - -X github.com/user/project/cmd.Version={{.Version}}
      - -X github.com/user/project/cmd.Commit={{.Commit}}
      - -X github.com/user/project/cmd.BuildDate={{.Date}}

archives:
  - format: tar.gz
    files:
      - README.md
      - LICENSE

nfpms:
  - formats:
      - deb
      - rpm
    bindir: /usr/bin
    contents:
      - src: README.md
        dst: /usr/share/doc/myapp/README.md

checksum:
  name_template: 'checksums.txt'

changelog:
  sort: asc
```

**Makefile targets**:

```makefile
release:
    goreleaser release --clean

snapshot:
    goreleaser release --snapshot --clean

release-check:
    goreleaser check
```

**Usage**:

```bash
# Check configuration
make release-check

# Test locally without Git tag
make snapshot

# Create release (requires Git tag)
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
make release
```

### 3. Standard project structure

```text
myproject/
├── cmd/                    # Command-line applications
│   └── myapp/             # Main application
│       └── main.go
├── pkg/                    # Public libraries (importable by others)
│   └── mylib/
│       ├── types.go
│       └── lib.go
├── internal/              # Private application code (not importable)
│   └── service/
│       └── handler.go
├── build/                 # Build output directory
├── .github/               # GitHub-specific files
│   └── workflows/
│       └── release.yml
├── .goreleaser.yaml      # GoReleaser configuration
├── .gitignore            # Git ignore patterns
├── go.mod                # Go module definition
├── go.sum                # Go dependencies checksums
├── Makefile              # Build automation
├── README.md             # Project documentation
├── LICENSE               # License file
└── CHANGELOG.md          # Release notes (optional)
```

### 4. Makefile with standard targets

Essential targets for every Go project:

```makefile
.PHONY: build clean install test lint deps run help

BINARY=myapp
BUILD_DIR=build

build:
    @mkdir -p $(BUILD_DIR)
    go build -o $(BUILD_DIR)/$(BINARY) ./cmd/myapp

install: build
    @cp $(BUILD_DIR)/$(BINARY) $(GOPATH)/bin/$(BINARY)

clean:
    @rm -rf $(BUILD_DIR)
    @go clean

test:
    go test -v ./...

test-coverage:
    go test -v -coverprofile=coverage.out ./...
    go tool cover -html=coverage.out -o coverage.html

lint:
    golangci-lint run

deps:
    go mod download
    go mod tidy

run: build
    ./$(BUILD_DIR)/$(BINARY)

help:
    @echo "Available targets:"
    @echo "  build    - Build the binary"
    @echo "  install  - Install to GOPATH/bin"
    @echo "  clean    - Remove build artifacts"
    @echo "  test     - Run tests"
    @echo "  lint     - Run linter"
    @echo "  deps     - Manage dependencies"
    @echo "  run      - Build and run"
```

## Development tools

### 5. Linting and code quality

**golangci-lint** - Fast, comprehensive linter aggregator.

**Installation**:

```bash
# macOS
brew install golangci-lint

# Linux
curl -sSfL https://raw.githubusercontent.com/golangci/golangci-lint/master/install.sh | sh -s -- -b $(go env GOPATH)/bin
```

**Configuration** (.golangci.yml):

```yaml
run:
  timeout: 5m
  tests: true

linters:
  enable:
    - gofmt
    - govet
    - errcheck
    - staticcheck
    - unused
    - gosimple
    - ineffassign
    - typecheck
    - misspell
    - gocritic
    - gocyclo
    - goimports

linters-settings:
  gocyclo:
    min-complexity: 15
  gocritic:
    enabled-tags:
      - diagnostic
      - performance
      - style
```

**Usage**:

```bash
# Run linter
make lint

# Auto-fix issues
golangci-lint run --fix
```

### 6. Testing setup

**Test file naming**: `*_test.go`

**Test organization**:

```go
package mylib_test  // External package testing

import (
    "testing"
    "github.com/user/project/pkg/mylib"
)

func TestFunction(t *testing.T) {
    tests := []struct {
        name    string
        input   string
        want    string
        wantErr bool
    }{
        {
            name:  "valid input",
            input: "test",
            want:  "expected",
        },
    }

    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            got, err := mylib.Function(tt.input)
            if (err != nil) != tt.wantErr {
                t.Errorf("Function() error = %v, wantErr %v", err, tt.wantErr)
                return
            }
            if got != tt.want {
                t.Errorf("Function() = %v, want %v", got, tt.want)
            }
        })
    }
}
```

**Test commands**:

```bash
# Run all tests
go test ./...

# Run with coverage
go test -cover ./...

# Verbose output
go test -v ./...

# Run specific test
go test -run TestFunction ./pkg/mylib
```

### 7. Git configuration

**.gitignore**:

```gitignore
# Binaries
*.exe
*.exe~
*.dll
*.so
*.dylib
*.test
*.out

# Build directories
build/
dist/

# Go workspace
go.work
go.work.sum

# IDE
.idea/
.vscode/
*.swp
*.swo

# OS files
.DS_Store
Thumbs.db

# Coverage
coverage.out
coverage.html

# Config with secrets
*.local
.env
```

## Documentation

### 8. README structure

Essential sections for a good README:

```markdown
# Project Name

Brief description (1-2 sentences).

## Features

- Feature 1
- Feature 2
- Feature 3

## Installation

### From source
bash
git clone https://github.com/user/project.git
cd project
make build


### Using Go
bash
go install github.com/user/project/cmd/myapp@latest


## Quick start

bash
# Basic usage
myapp command


## Commands

- `command1` - Description
- `command2` - Description

## Configuration

Configuration options and examples.

## Development

bash
make build
make test
make lint


## License

Apache 2.0 (or your chosen license)
```

### 9. Code documentation

Follow Go documentation conventions:

```go
// Package mylib provides functionality for X.
//
// This package is designed for Y use cases.
package mylib

// Function does X and returns Y.
// It accepts parameter Z which must be non-empty.
//
// Example:
//
//     result, err := Function("input")
//     if err != nil {
//         log.Fatal(err)
//     }
//
// Returns an error if the input is invalid.
func Function(input string) (string, error) {
    // Implementation
}
```

## CI/CD

### 10. GitHub Actions for releases

**.github/workflows/release.yml**:

```yaml
name: Release

on:
  push:
    tags:
      - 'v*'

permissions:
  contents: write

jobs:
  goreleaser:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-go@v5
        with:
          go-version: '1.23'
      - name: Run GoReleaser
        uses: goreleaser/goreleaser-action@v6
        with:
          distribution: goreleaser
          version: latest
          args: release --clean
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

### 11. GitHub Actions for CI

**.github/workflows/ci.yml**:

```yaml
name: CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-go@v5
        with:
          go-version: '1.23'
      - name: Run tests
        run: go test -v -race -coverprofile=coverage.out ./...
      - name: Upload coverage
        uses: codecov/codecov-action@v4
        with:
          file: ./coverage.out

  lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-go@v5
        with:
          go-version: '1.23'
      - name: golangci-lint
        uses: golangci/golangci-lint-action@v6
        with:
          version: latest
```

## Dependency management

### 12. Go modules best practices

```bash
# Initialize module
go mod init github.com/user/project

# Add dependencies (automatically updates go.mod)
go get github.com/spf13/cobra@latest

# Update dependencies
go get -u ./...

# Tidy up (remove unused, add missing)
go mod tidy

# Verify dependencies
go mod verify

# Vendor dependencies (optional)
go mod vendor
```

**go.mod example**:

```go
module github.com/user/project

go 1.23

require (
    github.com/spf13/cobra v1.8.0
    github.com/stretchr/testify v1.9.0
)
```

## Additional best practices

### 13. Semantic versioning

Follow SemVer (MAJOR.MINOR.PATCH):

- **MAJOR**: Breaking changes
- **MINOR**: New features (backward compatible)
- **PATCH**: Bug fixes

Example tags:

- `v1.0.0` - First stable release
- `v1.1.0` - Added new feature
- `v1.1.1` - Bug fix
- `v2.0.0` - Breaking changes

### 14. Changelog management

Use conventional commits for automatic changelog generation:

- `feat:` - New features
- `fix:` - Bug fixes
- `docs:` - Documentation changes
- `chore:` - Maintenance tasks
- `refactor:` - Code refactoring
- `test:` - Test additions/changes
- `perf:` - Performance improvements

GoReleaser can auto-generate changelogs from these commit messages.

### 15. License

Choose and include a LICENSE file:

- **MIT**: Permissive, simple
- **Apache 2.0**: Permissive, includes patent grant
- **GPL**: Copyleft, requires derivative works to be open source

Add license header to files:

```go
// Copyright 2025 Your Name
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
```

## New project checklist

When starting a new Go project:

- [ ] Initialize Git repository and push to GitHub
- [ ] Create go.mod with `go mod init`
- [ ] Set up standard directory structure (cmd/, pkg/, internal/)
- [ ] Create Makefile with essential targets
- [ ] Add version management code and Makefile flags
- [ ] Create .goreleaser.yaml configuration
- [ ] Add .gitignore file
- [ ] Create README.md with project information
- [ ] Add LICENSE file
- [ ] Set up golangci-lint with .golangci.yml
- [ ] Create GitHub Actions workflows (ci.yml, release.yml)
- [ ] Write initial tests
- [ ] Tag first release (v0.1.0 or v1.0.0)
- [ ] Test release process with `make snapshot`

## Useful tools and libraries

### CLI applications

- **cobra** - CLI framework with commands and flags
- **viper** - Configuration management
- **lipgloss** - Terminal styling
- **bubbletea** - TUI framework

### Testing

- **testify** - Test assertions and mocking
- **gomock** - Mock generation
- **httptest** - HTTP testing

### Utilities

- **logrus** or **zap** - Structured logging
- **errors** - Error wrapping (or use Go 1.13+ errors)
- **validator** - Struct validation

## References

- [Effective Go](https://go.dev/doc/effective_go)
- [Go Code Review Comments](https://github.com/golang/go/wiki/CodeReviewComments)
- [Standard Go Project Layout](https://github.com/golang-standards/project-layout)
- [GoReleaser Documentation](https://goreleaser.com/)
- [golangci-lint](https://golangci-lint.run/)
- [Semantic Versioning](https://semver.org/)
