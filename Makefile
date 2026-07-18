.PHONY: install dev format lint test clean

# Python environment
VENV = .venv
PYTHON = $(VENV)/bin/python
PIP = $(VENV)/bin/pip
UVICORN = $(VENV)/bin/uvicorn
PYTEST = $(VENV)/bin/pytest

$(VENV)/bin/activate: requirements.txt requirements-dev.txt
	python3 -m venv $(VENV)
	$(PIP) install -r requirements-dev.txt
	touch $(VENV)/bin/activate

install: $(VENV)/bin/activate

dev: install
	# Start the development server with live reload
	$(UVICORN) main:app --reload --port 5000

format: install
	$(VENV)/bin/black .
	$(VENV)/bin/isort .

lint: install
	$(VENV)/bin/flake8 --exclude=.venv --max-line-length=88 .

test: install
	PYTHONPATH=. $(PYTEST) tests/

clean:
	rm -rf __pycache__
	rm -rf .venv
	rm -rf *.db
	rm -rf .pytest_cache

