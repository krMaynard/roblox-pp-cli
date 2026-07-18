.PHONY: build test lint install clean

build:
	go build -o bin/roblox-pp-cli ./cmd/roblox-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/roblox-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/roblox-pp-mcp ./cmd/roblox-pp-mcp

install-mcp:
	go install ./cmd/roblox-pp-mcp

build-all: build build-mcp
