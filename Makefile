# Makefile for the path-works.net Hugo site.
# Deployment to GitHub Pages runs in CI (.github/workflows/hugo.yaml); this file
# is for building and previewing locally.

HUGO ?= hugo
BUILDFLAGS ?= --gc --minify
PORT ?= 8087

# Build the site into ./public.
build:
	"$(HUGO)" build $(BUILDFLAGS)

# Local test: build + serve with live reload on http://localhost:8087.
serve:
	"$(HUGO)" server --port $(PORT) $(BUILDFLAGS)

# Faster preview (serve without writing files to disk).
preview:
	"$(HUGO)" server --port $(PORT) --noBuildLock

clean:
	[ ! -d public ] || rm -rf public
	[ ! -d resources ] || rm -rf resources
	[ ! -f .hugo_build.lock ] || rm -f .hugo_build.lock

# Deploy is handled by the GitHub Pages Action; just push to main.
deploy:
	@echo "Deploy runs in CI: git commit && git push -u origin main triggers .github/workflows/hugo.yaml"

.PHONY: build serve preview clean deploy
