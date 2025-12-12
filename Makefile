# Use bash shell
SHELL := /bin/bash

#install virtualenv step from IBM
virtualenv:
	pip3 install virtualenv

# create a virtual environment my_env and activate from I
viractivate:
	virtualenv my_env && source my_env/bin/activate

# install packeage to vir from IBM
install:
	pip3 install -r requirements.txt

# gather package info 
freeze:
	pip3 freeze >> requirements.txt

# Create virtual environment
venv:
	python3 -m venv venv

# Activate venv and install dependencies
install: venv
	. venv/bin/activate && pip install -r requirements.txt

# Freeze dependencies into requirements.txt
#freeze:
#	. venv/bin/activate && pip freeze > requirements.txt

# Run the application (example)
run:
	. venv/bin/activate && python app.py

# Run tests (if you have tests/)
test:
	. venv/bin/activate && pytest -q

# Clean Python cache files
clean:
	find . -type d -name "__pycache__" -exec rm -r {} +