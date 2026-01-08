COMPOSE_FILE := docker/compose.yml
COMPOSE := docker compose -f $(COMPOSE_FILE)

.PHONY: compose-up compose-down compose-build
.PHONY: bootstrap-local

compose-up:
	$(COMPOSE) up -d

compose-down:
	$(COMPOSE) down

compose-build:
	$(COMPOSE) build

bootstrap-local:
	bash scripts/bootstrap-local.sh
