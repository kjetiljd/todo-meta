.PHONY: $(shell sed -n -e '/^$$/ { n ; /^[^ .\#][^ ]*:/ { s/:.*$$// ; p ; } ; }' $(MAKEFILE_LIST))

help: # Extracts make targets with doble-hash comments and prints them
	@grep -hE '^\S+:.*##' $(MAKEFILE_LIST) | sed -e 's/:.*##\s*/ : /' | while IFS=' : ' read -r cmd desc; do \
		printf "\033[36m%-20s\033[0m %s\n" "$$cmd" "$$desc"; \
	done

meta-update: ## Pull all repos (fast-forward only) and clone any repos in .meta.yaml that aren't cloned locally
	@meta git update

pull: ## Run git pull --all --rebase --autostash on all repos
	@meta git pull --all --rebase --autostash

build: ## Build all sub-projects with make build
	@meta --exclude . exec -- make build

test: ## Test all sub-projects with make test
	@meta --exclude . exec -- make test

list-local-commits: ## shows local, unpushed, commits
	@meta exec -- git log --oneline origin/HEAD..HEAD
