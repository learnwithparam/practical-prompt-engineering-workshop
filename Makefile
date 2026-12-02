.PHONY: help setup install run dev check verify build up down logs shell clean
.DEFAULT_GOAL := help

help: ## Show this help
	@echo "Practical Prompt Engineering Workshop"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

.env:
	@cp env.example .env
	@echo "Created .env. Paste your ANTHROPIC_API_KEY into it."

setup: .env ## Create .env and install the packages
	@command -v uv >/dev/null 2>&1 || { echo "uv is missing. Install it: https://docs.astral.sh/uv/getting-started/installation/"; exit 1; }
	@uv sync
	@echo "Ready. Next: make run"

install: ## Install the packages again
	@uv sync

run: ## Start JupyterLab on http://localhost:8888
	@uv run jupyter lab --port=8888

dev: setup run ## Set up, then start JupyterLab

check: ## Offline check: plain English, one model file, a README that matches
	@uv run python scripts/check.py

verify: ## Paid proof: run every notebook on a real model (needs a key)
	@uv run python scripts/verify.py

build: ## Build the Docker image
	docker compose build

up: .env ## Start JupyterLab in Docker on http://localhost:8888
	docker compose up -d
	@echo "Running at http://localhost:8888"

down: ## Stop the Docker container
	docker compose down

logs: ## Follow the container logs
	docker compose logs -f

shell: ## Open a shell in the container
	docker compose exec jupyter /bin/bash

clean: ## Remove the virtualenv and caches
	rm -rf .venv
	find . -type d \( -name __pycache__ -o -name .ipynb_checkpoints \) -prune -exec rm -rf {} +
