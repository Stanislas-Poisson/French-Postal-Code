## —— 🗄️ Database ——

.PHONY: migrate
migrate: ## Run the database migrations
	$(ARTISAN) migrate --force

.PHONY: db-reset
db-reset: ## Drop all the tables and migrate again
	$(ARTISAN) migrate:fresh --force
