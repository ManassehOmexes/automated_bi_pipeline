.PHONY: help setup start stop clean dbt-run dbt-test

help:
	@echo "Modern Data Pipeline - Commands"
	@echo "================================"
	@echo "make setup      - Install dependencies"
	@echo "make start      - Start PostgreSQL"
	@echo "make stop       - Stop PostgreSQL"
	@echo "make clean      - Remove containers and volumes"
	@echo "make load       - Load data to Bronze"
	@echo "make dbt-run    - Run dbt transformations"
	@echo "make dbt-test   - Run dbt tests"

setup:
	python -m venv venv
	. venv/bin/activate && pip install -r requirements.txt
	@echo "✅ Setup complete! Activate venv: source venv/bin/activate"

start:
	docker-compose up -d
	@echo "Waiting for PostgreSQL to be healthy..."
	@sleep 10
	@echo "PostgreSQL ready!"

stop:
	docker-compose stop

clean:
	docker-compose down -v
	@echo "Cleaned!"

load:
	python ingestion/load_bronze.py

dbt-run:
	cd dbt_project && dbt run

dbt-test:
	cd dbt_project && dbt test
