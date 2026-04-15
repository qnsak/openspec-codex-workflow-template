.PHONY: help spec-list spec-show spec-validate spec-status spec-archive test lint fmt verify

help:
	@echo "Available targets:"
	@echo "  make spec-list"
	@echo "  make spec-show CHANGE=<change-id>"
	@echo "  make spec-validate CHANGE=<change-id>"
	@echo "  make spec-status CHANGE=<change-id>"
	@echo "  make spec-archive CHANGE=<change-id>"
	@echo "  make test"
	@echo "  make lint"
	@echo "  make fmt"
	@echo "  make verify"

spec-list:
	openspec list

spec-show:
	@test -n "$(CHANGE)" || (echo "Usage: make spec-show CHANGE=<change-id>" && exit 1)
	openspec show $(CHANGE)

spec-validate:
	@test -n "$(CHANGE)" || (echo "Usage: make spec-validate CHANGE=<change-id>" && exit 1)
	openspec validate $(CHANGE)

spec-status:
	@test -n "$(CHANGE)" || (echo "Usage: make spec-status CHANGE=<change-id>" && exit 1)
	openspec status --change $(CHANGE)

spec-archive:
	@test -n "$(CHANGE)" || (echo "Usage: make spec-archive CHANGE=<change-id>" && exit 1)
	openspec archive $(CHANGE) --yes

test:
	@echo "No project test command configured yet."
	@echo "Replace this target with your runtime-specific test command."

lint:
	@echo "No lint command configured yet."
	@echo "Replace this target with your runtime-specific lint command."

fmt:
	@echo "No format command configured yet."
	@echo "Replace this target with your runtime-specific formatting command."

verify: lint test
