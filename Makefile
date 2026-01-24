.PHONY: build deploy sync validate delete
.PHONY: help
.PHONY: setup install
.PHONY: lint format format-check test
.PHONY: lambda-build lambda-invoke lambda-clean

help:
	@echo "Available targets:"
	@echo "  setup            - Initial setup (install dependencies)"
	@echo "  install          - Install root and Lambda dependencies"
	@echo ""
	@echo "  build            - Build SAM application"
	@echo "  deploy           - Deploy to AWS"
	@echo "  sync             - Start sam sync with watch mode"
	@echo "  validate         - Validate SAM template"
	@echo "  delete           - Delete the deployed stack"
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

build:
	sam build

deploy: build
	sam deploy

sync:
	sam sync --watch

validate:
	sam validate --lint

delete:
	sam delete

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
