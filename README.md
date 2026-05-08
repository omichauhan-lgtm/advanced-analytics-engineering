# ⚡ End-to-End Analytics Engineering System

![Status](https://img.shields.io/badge/Status-Production_Ready-success?style=for-the-badge)
![Tech Stack](https://img.shields.io/badge/Stack-dbt_|_Advanced_SQL_|_Snowflake-blue?style=for-the-badge)

> **Production-Grade Modern Data Stack Implementation**  
> *Architecting a highly scalable data transformation layer processing 1M+ records.*

## 📌 Executive Summary
This repository demonstrates enterprise-grade **Analytics Engineering**. It implements a complete Modern Data Stack transformation layer using **dbt Core** to model raw transactional data into clean Fact and Dimension tables. The architecture enforces strict testing, documentation, and automated CI/CD linting, enabling robust BI reporting on metrics like LTV, Cohort Retention, and Rolling Revenue.

## 🏗 Architecture & Data Lineage

```mermaid
graph LR
    A[(Raw Data\nS3/CSV)] -->|Ingestion| B["Staging Layer\n'models/staging/'"]
    
    subgraph Transformation ["dbt Transformation Core"]
    B -->|Deduplication & Casting| C["Marts Layer\n'models/marts/'"]
    C -->|dim_customers| D["Analytics Layer\n'models/analytics/'"]
    C -->|fact_orders| D
    end
    
    D -->|Cohort Retention| E[BI Dashboards]
    D -->|LTV Segmentation| E
    
    F[GitHub Actions] -.->|SQLFluff Linting & dbt test| B
    F -.-> C
    F -.-> D
```

## 🚀 Key Engineering Implementations
* **3-Layer Architecture**: Strict separation of concerns (Staging $\rightarrow$ Marts $\rightarrow$ Analytics).
* **Advanced SQL**: Utilization of complex Window Functions (`SUM OVER`, `ROW_NUMBER`, `NTILE`) for decile analysis and rolling 30-day moving averages.
* **Data Quality Gates**: Enforcement of schema rules, handling nulls/duplicates natively in the pipeline.
* **CI/CD Integration**: Automated `sqlfluff` linting via GitHub Actions to maintain code quality.

## 🛠 Tech Stack
* **Data Transformation**: `dbt Core`, `Advanced SQL`
* **Data Mocking**: `Python`, `Pandas`, `Faker`
* **CI/CD & Quality**: `GitHub Actions`, `SQLFluff`

## 💻 Quick Start & Setup

Since this is a showcase, I have included a custom Python Data Generator to create realistic "Raw" CSVs compliant with the schema.

### Automatic Setup
```bash
# Install dependencies and generate 1M+ mock records
make setup
make generate
```

### Manual Run
1. Install dependencies:
   ```bash
   pip install pandas faker dbt-core dbt-snowflake sqlfluff
   ```
2. Run the mock data generator:
   ```bash
   python generate_data.py
   ```
   *This outputs `raw_orders.csv` and `raw_customers.csv` into the `seeds/` directory.*
3. Run the dbt pipeline:
   ```bash
   dbt seed
   dbt run
   dbt test
   ```

---
*Built by [Omii Chauhan](https://github.com/omichauhan-lgtm)*
