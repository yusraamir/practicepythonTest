
# Use a local virtual environment to avoid installing into system Python (PEP 668)
VENV ?= .venv
PYTHON := $(VENV)/bin/python
PIP := $(VENV)/bin/pip

.PHONY: ci-check install-deps lint test clean

ci-check: install-deps lint test

install-deps:
	# Create venv if missing
	if [ ! -d "$(VENV)" ]; then \
		command -v python3 >/dev/null 2>&1 && python3 -m venv $(VENV) || python -m venv $(VENV); \
	fi
	$(PYTHON) -m pip install --upgrade pip setuptools wheel
	$(PIP) install -r requirements.txt
	# ensure pytest-cov is available for coverage reporting
	$(PIP) install pytest-cov

lint:
	# check import sorting
	$(VENV)/bin/isort --check-only --diff src/ tests/
	# check formatting
	$(VENV)/bin/black --check --diff src/ tests/
	# run pylint (fail if score < 8.0)
	$(VENV)/bin/pylint src/ tests/ --fail-under=8.0

test:
	# run tests with coverage (fail if coverage < 100%)
	$(VENV)/bin/pytest --cov=src --cov-report=term-missing --cov-report=xml --cov-fail-under=100

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +

