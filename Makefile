SHELL := /bin/bash
PROJECT_DIR := src
IMAGE := platformer-toolchain:dev
GODOT ?= godot

.PHONY: help run editor docker-build docker-godot-version export-linux clean

help:
	@echo "Targets:"
	@echo "  make run             - Run game natively (requires godot4 on PATH)"
	@echo "  make editor          - Open editor natively"
	@echo "  make docker-build    - Build toolchain image"
	@echo "  make docker-godot-version - Print Godot version inside toolchain"
	@echo "  make export-linux    - Headless export Linux build to dist/"
	@echo "  make clean           - Remove dist/ and Godot caches"

run:
	$(GODOT) --path $(PROJECT_DIR)

editor:
	$(GODOT) --editor --path $(PROJECT_DIR)

docker-build:
	docker build -t $(IMAGE) -f tools/docker/Dockerfile .

docker-godot-version:
	docker run --rm -it $(IMAGE) --version

export-linux: docker-build
	mkdir -p dist/linux
	# Headless export; requires export_presets.cfg in game/
	docker run --rm -it \
		-v $$PWD/$(PROJECT_DIR):/workspace/$(PROJECT_DIR) \
		-v $$PWD/dist:/workspace/dist \
		$(IMAGE) \
		--headless --path /workspace/$(PROJECT_DIR) \
		--export-release "Linux/X11" /workspace/dist/linux/platformer.x86_64

clean:
	rm -rf dist
	rm -rf $(PROJECT_DIR)/.godot $(PROJECT_DIR)/.import $(PROJECT_DIR)/.export
