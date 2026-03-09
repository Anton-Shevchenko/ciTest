.PHONY: help dev build run stop clean logs

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

dev: ## Start development server with hot reload
	docker-compose up --build

build: ## Build the application
	docker-compose build

run: ## Run the application in background
	docker-compose up -d

stop: ## Stop the application
	docker-compose down

clean: ## Clean up containers and volumes
	docker-compose down -v
	rm -rf tmp/

logs: ## Show application logs
	docker-compose logs -f app

shell: ## Open shell in container
	docker-compose exec app sh
