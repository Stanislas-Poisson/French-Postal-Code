# Docker runtime of the project (the quality tools above run on the host)
COMPOSE := docker compose -p frenchpostalcode
ARTISAN := $(COMPOSE) exec -T php php artisan

## —— 🐳 Docker ——

.PHONY: start
start: ## Start the containers (php, mysql, redis, horizon) and prepare the application
	$(COMPOSE) up -d mysql redis php
	$(COMPOSE) exec -T php composer install --no-interaction --prefer-dist --optimize-autoloader
	@test -f .env || cp .env.example .env
	$(COMPOSE) exec -T php sh -c 'grep -q "^APP_KEY=base64" .env || php artisan key:generate'
	$(ARTISAN) migrate --force
	$(COMPOSE) --profile queue up -d horizon

.PHONY: stop
stop: ## Stop the project and remove its containers, network and volumes
	$(COMPOSE) down -v --remove-orphans

.PHONY: ssh
ssh: ## Open a shell in the php container
	$(COMPOSE) exec php bash
