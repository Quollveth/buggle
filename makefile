TARGET := buggle
BIN_DIR := ./bin
DAEMON := $(TARGET)_daemon

GOFLAGS :=

all: server daemon

server:
	@mkdir -p $(BIN_DIR)/server
	go build $(GOFLAGS) -o $(BIN_DIR)/server/$(TARGET) ./cmd/server

daemon:
	@mkdir -p $(BIN_DIR)
	cp ./cmd/daemon/buggle.service $(BIN_DIR)/
	go build $(GOFLAGS) -o $(BIN_DIR)/$(DAEMON) ./cmd/daemon

run_server:
	go run ./cmd/server 2> log

run_daemon:
	go run ./cmd/daemon

run:
	$(MAKE) run_daemon & $(MAKE) run_server
	wait

clean:
	rm -fr $(BIN_DIR) log

.PHONY: all server daemon clean run_server run_daemon run $(TARGET)
