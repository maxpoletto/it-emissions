.PHONY: all app doc clean

all: app doc

app:
	$(MAKE) -C src all

doc:
	$(MAKE) -C doc all

clean:
	$(MAKE) -C src clean
	$(MAKE) -C doc clean

PUBLISH ?= ../system/bin/publish-project
PORT ?= 8000
SITE_DIR = app/site/it-emissions

.PHONY: build preview deploy-staging deploy-status deploy-prod rollback prune-check prune

# Reuse the standalone layout. The UZH build has a separate lifecycle.
build: node_modules/.bin/esbuild
	npm run build -- --deployment-environment maxp --output "$(SITE_DIR)/index.html"

node_modules/.bin/esbuild: package.json package-lock.json
	npm ci --no-fund --no-audit

preview: build
	@echo "Open http://127.0.0.1:$(PORT)/it-emissions/"
	python3 -m http.server --bind 127.0.0.1 --directory app/site $(PORT)

deploy-staging: build
	"$(PUBLISH)" it-emissions staging "$(SITE_DIR)"

deploy-status:
	"$(PUBLISH)" it-emissions status

deploy-prod:
	"$(PUBLISH)" it-emissions promote

rollback prune-check prune:
	"$(PUBLISH)" it-emissions $@
