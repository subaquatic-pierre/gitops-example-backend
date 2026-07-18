.PHONY: install dev format lint clean

# Python environment
VENV = .venv
PYTHON = $(VENV)/bin/python
PIP = $(VENV)/bin/pip
UVICORN = $(VENV)/bin/uvicorn

$(VENV)/bin/activate: requirements.txt
	python3 -m venv $(VENV)
	$(PIP) install -r requirements.txt
	touch $(VENV)/bin/activate

install: $(VENV)/bin/activate

dev: install
	# Start the development server with live reload
	$(UVICORN) main:app --reload --port 5000

format: install
	$(VENV)/bin/black .
	$(VENV)/bin/isort .

lint: install
	$(VENV)/bin/flake8 .

clean:
	rm -rf __pycache__
	rm -rf .venv
	rm -rf *.db
