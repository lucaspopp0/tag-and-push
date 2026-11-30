# Targets used by the slingshot-pipelines check-github-action workflow.

.PHONY: lint unit-test build

node_modules: package-lock.json
	npm ci
	touch node_modules

lint: node_modules
	npm run lint

unit-test: node_modules
	npm run test

# Type-check, then repack dist/. The pipeline commits dist/ if it changed.
build: node_modules
	npm run build
	npm run pack
