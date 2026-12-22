PYTHON ?= $(shell if command -v uv >/dev/null 2>&1; then echo "uv run --quiet python"; else echo "python3"; fi)

.PHONY: generate validate check

generate:
	$(PYTHON) scripts/generate.py

validate:
	$(PYTHON) scripts/validate.py

check: validate
