BIN    := stomp-phone
GOOS   := linux
GOARCH := amd64

.PHONY: help build lint update clean all

help:
	@echo "build       build $(BIN)"
	@echo "lint        golangci-lint fmt + golangci-lint run"
	@echo "update      upgrade deps + go mod tidy"
	@echo "clean       remove build artifacts"
	@echo "all         update + lint + build"

build:
	@CGO_ENABLED=0 GOOS=$(GOOS) GOARCH=$(GOARCH) go build -ldflags="-s -w" -trimpath -o $(BIN) .
	@upx --best --lzma $(BIN)

lint:
	@golangci-lint fmt
	@golangci-lint run

update:
	@go get -u ./...
	@go mod tidy

clean:
	@rm -vf $(BIN)

all: update lint build
