BIN = bin

.PHONY: all
all: $(BIN)/histogram

$(BIN)/histogram: histogram.go | $(BIN)
	go build -o $(BIN)/histogram

.PHONY: test
test: $(wildcard *.go)
	go test

.PHONY: format
format: $(wildcard *.go)
	go fmt

$(BIN):
	mkdir -p $(BIN)

.PHONY: clean
clean:
	rm -rf $(BIN)
