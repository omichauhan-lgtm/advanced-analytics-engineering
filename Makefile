.PHONY: all setup generate clean

all: setup generate

setup:
	@echo "Installing dependencies..."
	pip install pandas faker sqlfluff

generate:
	@echo "Generating seed data..."
	python generate_data.py

lint:
	@echo "Linting SQL models..."
	sqlfluff lint models --dialect postgres

clean:
	@echo "Cleaning up generated seeds..."
	rm -f seeds/*.csv
