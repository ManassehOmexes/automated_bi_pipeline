# Modern Data Pipeline

![Status](https://img.shields.io/badge/status-in_development-yellow)
![Python](https://img.shields.io/badge/python-3.11-blue)
![dbt](https://img.shields.io/badge/dbt-1.7.4-orange)

## 🎯 Overview

Production-ready ELT data pipeline using **Medallion Architecture** with dbt, PostgreSQL, and modern data engineering practices.

## Architecture

Data Source (CSV/API)
        ↓
  Python Ingestion
        ↓
  Bronze Layer (Raw)
        ↓
  dbt Transformation
        ↓
  Silver Layer (Cleaned)
        ↓
  dbt Aggregation
        ↓
  Gold Layer (Business Metrics)

## Tech Stack

| Component | Technology |
| Language | Python 3.11 |
| Database | PostgreSQL 15 |
| Transformation | dbt 1.7.4 |
| Containerization | Docker |
| Orchestration | Airflow (coming) |

## Quick Start

### Prerequisites

- Python 3.11+
- Docker & Docker Compose
- Git

### Setup

```bash
# 1. Clone repository
git clone https://github.com/[username]/modern-data-pipeline.git
cd modern-data-pipeline

# 2. Create environment
cp .env.example .env
# Edit .env with your credentials

# 3. Setup Python environment
make setup
source venv/bin/activate  # Linux/Mac
# venv\Scripts\activate   # Windows

# 4. Start database
make start

# 5. Load data
make load

# 6. Run transformations
make dbt-run

# 7. Run tests
make dbt-test
```

## Project Structure

modern-data-pipeline/
├── ingestion/          # Data loading scripts
├── dbt_project/        # dbt models (Bronze/Silver/Gold)
├── data/               # Raw data files
├── docs/               # Documentation
├── .github/workflows/  # CI/CD pipelines

## Learning Path

This project follows a **9-month roadmap** to build production-ready data engineering skills:

- **Phase 1:** Foundation (Git, Docker, SQL)
- **Phase 2:** Modern ELT (dbt, Medallion Architecture)
- **Phase 3:** Orchestration (Airflow)
- **Phase 4:** Cloud Deployment (AWS)
- **Phase 5:** ML Integration (MLflow, Prophet)

See [`docs/MASTERPLAN.md`](docs/MASTERPLAN.md) for details.

## Data Quality

- **Bronze:** Raw data validation
- **Silver:** Schema + data tests
- **Gold:** Business logic tests

All tests run automatically via `make dbt-test`

## Contributing

This is a learning project. Feel free to fork and adapt!

## License

MIT

## 👤 Author

### Manasseh Omexes

- GitHub: [@ManassehOmexes](https://github.com/ManassehOmexes)
- LinkedIn: [Manasseh Amoah](https://linkedin.com/in/yourprofile)

---

**Status:** Day 28 - dbt Migration Phase
