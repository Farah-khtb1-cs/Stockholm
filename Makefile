.PHONY: all build run clean help

IMAGE_NAME = stockholm
CONTAINER_NAME = stockholm_container

all: build

build:
	@echo "Building Docker image..."
	docker build -t $(IMAGE_NAME) .

run:
	@echo "Running Stockholm container..."
	@echo "The infection folder will be mounted from your host system."
	docker run -it --rm \
		-v $(HOME)/infection:/root/infection \
		--name $(CONTAINER_NAME) \
		$(IMAGE_NAME)

exec:
	@echo "Executing stockholm in container..."
	docker run -it --rm \
		-v $(HOME)/infection:/root/infection \
		$(IMAGE_NAME) \
		python3 stockholm.py

clean:
	@echo "Cleaning up..."
	-docker rm -f $(CONTAINER_NAME) 2>/dev/null || true
	-docker rmi $(IMAGE_NAME) 2>/dev/null || true

help:
	@echo "Stockholm Makefile - Educational Ransomware Simulator"
	@echo ""
	@echo "Usage:"
	@echo "  make build    - Build the Docker image"
	@echo "  make run      - Run container with interactive shell"
	@echo "  make exec     - Execute stockholm program directly"
	@echo "  make clean    - Remove Docker image and containers"
	@echo "  make help     - Show this help message"
	@echo ""
	@echo "Note: Ensure ~/infection folder exists before running"
