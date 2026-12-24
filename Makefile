PYTHON ?= $(shell if command -v uv >/dev/null 2>&1; then echo "uv run --quiet python"; else echo "python3"; fi)

.PHONY: generate validate check showcase proof-lab verify-cookbook livestream season-2 release

generate:
	$(PYTHON) scripts/generate.py

validate:
	$(PYTHON) scripts/validate.py

showcase:
	bash examples/polyglot-journey/run.sh

proof-lab:
	bash examples/proof-lab/run.sh

verify-cookbook:
	bash examples/zero-sdk/verify.sh

livestream:
	bash examples/livestream-rewatch/run.sh --all

season-2:
	bash examples/season-2/run.sh

release: validate
	$(PYTHON) scripts/package_release.py

check: validate
