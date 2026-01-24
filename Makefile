.PHONY: build deploy sync validate delete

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
