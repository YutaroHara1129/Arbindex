COMPOSE_FILE := docker/compose.yml
COMPOSE := docker compose -f $(COMPOSE_FILE)

.PHONY: help
.PHONY: setup install
.PHONY: compose-up compose-down compose-build bootstrap-local
.PHONY: lint format format-check test
.PHONY: lambda-build lambda-invoke lambda-clean

help:
	@echo "Available targets:"
	@echo "  setup            - Initial setup (install dependencies)"
	@echo "  install          - Install root and Lambda dependencies"
	@echo ""
	@echo "  bootstrap-local  - Start LocalStack and bootstrap resources"
	@echo "  compose-up       - Start Docker Compose services"
	@echo "  compose-down     - Stop Docker Compose services"
	@echo "  compose-build    - Build Docker Compose services"
	@echo ""
	@echo "  lint             - Run ESLint"
	@echo "  format           - Format code with Prettier"
	@echo "  format-check     - Check code formatting"
	@echo "  test             - Run tests"
	@echo ""
	@echo "  lambda-build     - Build sample Lambda function"
	@echo "  lambda-invoke    - Build, deploy, and invoke sample Lambda"
	@echo "  lambda-clean     - Clean Lambda build artifacts"

setup: install

install:
	npm install
	cd services/lambdas/sample && npm install

compose-up:
	$(COMPOSE) up -d

compose-down:
	$(COMPOSE) down

compose-build:
	$(COMPOSE) build

bootstrap-local:
	bash scripts/bootstrap-local.sh

lint:
	npm run lint

format:
	npm run format

format-check:
	npm run format:check

test:
	npm run test

lambda-build:
	cd services/lambdas/sample && npm run build

lambda-invoke:
	bash scripts/invoke-lambda-sample.sh

lambda-clean:
	cd services/lambdas/sample && npm run clean
	rm -f services/lambdas/sample/function.zip
