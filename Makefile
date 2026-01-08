COMPOSE_FILE := docker/compose.yml
COMPOSE := docker compose -f $(COMPOSE_FILE)

.PHONY: compose-up compose-down

compose-up:
	$(COMPOSE) up -d

compose-down:
	$(COMPOSE) down
