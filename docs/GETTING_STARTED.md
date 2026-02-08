# Getting Started

## Day 1: Setup

### 1. Environment Setup
```bash
make setup
source venv/bin/activate
```

### 2. Start Database
```bash
make start
```

### 3. Verify Connection
```bash
psql -U admin -h localhost -d data_pipeline -c "SELECT version();"
```

## Next Steps

- [ ] Load sample data (Day 28)
- [ ] Initialize dbt project (Day 28)
- [ ] Create first Bronze model (Day 29)
