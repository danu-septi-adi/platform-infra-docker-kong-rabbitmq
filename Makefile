.PHONY: up-core up-data up-obs down ps logs

up-core:
	docker compose --profile core up -d

up-data:
	docker compose --profile core --profile data-polyglot up -d

up-obs:
	docker compose --profile core --profile observability up -d

down:
	docker compose down

ps:
	docker compose ps

logs:
	docker compose logs -f
