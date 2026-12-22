PYTHON ?= $(shell if command -v uv >/dev/null 2>&1; then echo "uv run --quiet python"; else echo "python3"; fi)

.PHONY: generate validate check showcase proof-lab release

generate:
	$(PYTHON) scripts/generate.py

validate:
	$(PYTHON) scripts/validate.py

showcase:
	bash examples/polyglot-journey/run.sh

proof-lab:
	bash examples/proof-lab/run.sh

release: validate
	$(PYTHON) scripts/package_release.py

check: validate
